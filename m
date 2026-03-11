From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsd: init at 3.0.0
Date: Wed, 11 Mar 2026 16:29:41 +0000
Message-ID: <498943.patch.3c816b70d8d2@nixpkgs.nixlore.dev>
In-Reply-To: <498943@nixpkgs.nixlore.dev>
References: <498943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498943/commits/3c816b70d8d2a8f5a945fb08e4ee51441d0671c2
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsd/package.nix | 83 +++++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/gs/gsd/package.nix

diff --git a/pkgs/by-name/gs/gsd/package.nix b/pkgs/by-name/gs/gsd/package.nix
new file mode 100644
index 000000000000..507db81baf98
--- /dev/null
+++ b/pkgs/by-name/gs/gsd/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nodejs_22,
+  makeWrapper,
+  fd,
+  ripgrep,
+  gh,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "gsd";
+  version = "3.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gsd-build";
+    repo = "gsd-2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IXdsW7rUE6TIaIVqLSzVDwYZE+plvRwCXfepoMj/wQQ=";
+  };
+
+  npmDepsHash = "sha256-qOrMx2yBywxjavt7g5253mcWmYhTO6bbS6eecn04Kew=";
+
+  webNpmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-web-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/web";
+    hash = "sha256-K6WndhLeST6jDgCetvUDeiJVkdPDzg6gz7pJjBqSi34=";
+  };
+
+  nodejs = nodejs_22;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  env.PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
+
+  # buildNpmPackage's hooks read these as plain env vars; under
+  # __structuredAttrs they are bash variables that need to be exported.
+  prePatch = ''
+    export npmDeps webNpmDeps
+  '';
+
+  postPatch = ''
+    # The npm "files" array omits "extensions/" so workspace symlinks under
+    # node_modules/@gsd-extensions/* end up dangling after `npm pack`. Include
+    # the extensions sources so they ship with the package.
+    substituteInPlace package.json \
+      --replace-fail '"packages",' '"packages",
+        "extensions",'
+  '';
+
+  preBuild = ''
+    pushd web
+    makeCacheWritable=1 npmDeps="$webNpmDeps" npmConfigHook
+    popd
+  '';
+
+  postFixup =
+    let
+      binPath = lib.makeBinPath [
+        fd
+        ripgrep
+        gh
+      ];
+    in
+    ''
+      for bin in gsd gsd-cli; do
+        wrapProgram $out/bin/$bin --prefix PATH : ${binPath}
+      done
+    '';
+
+  meta = {
+    description = "Meta-prompting and spec-driven development system for autonomous coding agents";
+    homepage = "https://github.com/gsd-build/gsd-2";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ otavio ];
+    mainProgram = "gsd";
+  };
+})
