From: "Samir Talwar" <samir@functional.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phanpy: init at 2026.08.08.e6a2887
Date: Mon, 17 Aug 2026 21:30:31 +0000
Message-ID: <553720.patch.f9ed0fcd6896@nixpkgs.nixlore.dev>
In-Reply-To: <553720@nixpkgs.nixlore.dev>
References: <553720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553720/commits/f9ed0fcd689650782ef1f4c2dd934ea21a8df3ed
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phanpy/package.nix | 74 ++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/ph/phanpy/package.nix

diff --git a/pkgs/by-name/ph/phanpy/package.nix b/pkgs/by-name/ph/phanpy/package.nix
new file mode 100644
index 000000000000..60336ab6ac95
--- /dev/null
+++ b/pkgs/by-name/ph/phanpy/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  importNpmLock,
+  env ? { },
+}:
+let
+  commitHash = "e6a2887";
+  # Update this with: `git log -1 --format="%cI" <release tag>`
+  commitTime = "2026-08-08T11:57:34+08:00";
+  versionDate = lib.strings.replaceString "-" "." (lib.lists.head (lib.strings.split "T" commitTime));
+in
+buildNpmPackage (finalAttrs: {
+  pname = "phanpy";
+  version = "${versionDate}.${commitHash}";
+
+  src = fetchFromGitHub {
+    owner = "cheeaun";
+    repo = "phanpy";
+    rev = finalAttrs.version;
+    hash = "sha256-DB/TQAIEgXJajdTrXclbhGP4Ku8BZPpIoUNK8wT48WQ=";
+  };
+
+  npmDepsHash = "sha256-SsH0w4ySRobIwB63jrdg5u4d+5gOcwBYrMr1V2tcUxI=";
+  npmRebuildFlagsArray = [ "--ignore-scripts" ];
+
+  env = {
+    # This makes Vite behave in a sealed environment.
+    CI = true;
+    # The following environment variables are injected because Phanpy's build
+    # step tries to get them with `git`. As the ".git" directory is removed
+    # from the source, this doesn't work.
+    PHANPY_COMMIT_HASH = commitHash;
+    PHANPY_COMMIT_TIME = commitTime;
+    # Set the build time to the same as the commit time, as it will show up in
+    # the settings.
+    PHANPY_BUILD_TIME = commitTime;
+  }
+  // env; # The user-supplied environment variables take precedence.
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Run this part of the post-install script.
+    # We avoid `npm run postinstall` because it tries to download extra dependencies.
+    npm run generate-icons
+
+    # Build with Vite.
+    # We set `NODE_ENV` here, not globally, because we want dev dependencies to be installed.
+    NODE_ENV='production' npm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mv ./dist $out
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "A minimalistic opinionated Mastodon web client";
+    homepage = "https://phanpy.social";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      SamirTalwar
+    ];
+  };
+})
