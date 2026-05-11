From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multi-scrobbler: init at 0.15.0
Date: Mon, 11 May 2026 19:11:32 +0000
Message-ID: <519119.patch.c01ad2d366d1@nixpkgs.nixlore.dev>
In-Reply-To: <519119@nixpkgs.nixlore.dev>
References: <519119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519119/commits/c01ad2d366d16897fd6c58cf1f242d9edfb97f80
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multi-scrobbler/package.nix | 77 +++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/mu/multi-scrobbler/package.nix

diff --git a/pkgs/by-name/mu/multi-scrobbler/package.nix b/pkgs/by-name/mu/multi-scrobbler/package.nix
new file mode 100644
index 000000000000..c6d160a25d88
--- /dev/null
+++ b/pkgs/by-name/mu/multi-scrobbler/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  nodejs,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "multi-scrobbler";
+  version = "0.15.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "FoxxMD";
+    repo = "multi-scrobbler";
+    tag = finalAttrs.version;
+    hash = "sha256-vhda31xPLxGmnaU/3AnsrcafPvSE1IIbuRmj6xlttjc=";
+  };
+
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-dxNHz/r+ai8R9X+yVo5YaBWHPcvQKQUXa499HafAB00=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # A storybook devDependency refuses to install outside of pnpm, and native
+  # modules aren't needed regardless.
+  npmRebuildFlags = [ "--ignore-scripts" ];
+
+  # npm's --ignore-scripts skips patch-package too.
+  preBuild = ''
+    node_modules/.bin/patch-package
+  '';
+
+  npmBuildScript = "build:frontend";
+
+  postInstall = ''
+    npmPkgDir="$out/lib/node_modules/${finalAttrs.pname}"
+
+    # dist/ is gitignored; npm pack omits.
+    cp -r dist "$npmPkgDir/dist"
+
+    # node refuses type-stripping for any file under a "node_modules"
+    pkgDir="$out/libexec/${finalAttrs.pname}"
+    mkdir -p "$out/libexec"
+    mv "$npmPkgDir" "$pkgDir"
+    rmdir "$out/lib/node_modules" "$out/lib"
+
+    mkdir -p "$out/bin"
+
+    # node 24 runs TypeScript directly (built-in type stripping), no tsx needed.
+    makeWrapper "${lib.getExe nodejs}" "$out/bin/${finalAttrs.pname}" \
+      --add-flags "$pkgDir/src/backend/index.ts" \
+      --set NODE_ENV production \
+      --chdir "$pkgDir"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Scrobble music from many sources to many clients";
+    longDescription = ''
+      multi-scrobbler monitors music listening activity from many Sources
+      (Spotify, Jellyfin, Plex, Subsonic, Kodi, YouTube Music, Last.fm,
+      ListenBrainz, and more) and scrobbles to many Clients (Last.fm,
+      ListenBrainz, Maloja, Rocksky, teal.fm, and more).  A web interface
+      on port 9078 (PORT env var) provides status, logs, and OAuth flows.
+    '';
+    homepage = "https://github.com/FoxxMD/multi-scrobbler";
+    changelog = "https://github.com/FoxxMD/multi-scrobbler/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "multi-scrobbler";
+    platforms = lib.platforms.unix;
+  };
+})
