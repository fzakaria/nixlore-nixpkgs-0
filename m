From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] iggy: init at 0.8.0
Date: Mon, 11 May 2026 17:15:34 +0000
Message-ID: <519080.patch.7683f13ecff3@nixpkgs.nixlore.dev>
In-Reply-To: <519080@nixpkgs.nixlore.dev>
References: <519080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519080/commits/7683f13ecff39731cac692743ea2ce9cd88493fb
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/iggy/package.nix | 100 +++++++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/ig/iggy/package.nix

diff --git a/pkgs/by-name/ig/iggy/package.nix b/pkgs/by-name/ig/iggy/package.nix
new file mode 100644
index 000000000000..856c711f8c6c
--- /dev/null
+++ b/pkgs/by-name/ig/iggy/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildNpmPackage,
+  hwloc,
+  importNpmLock,
+  installShellFiles,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (
+  finalAttrs:
+  let
+    webUI = buildNpmPackage {
+      pname = "iggy-web-ui";
+      version = finalAttrs.version;
+
+      src = "${finalAttrs.src}/web";
+
+      npmDeps = importNpmLock { npmRoot = "${finalAttrs.src}/web"; };
+      npmConfigHook = importNpmLock.npmConfigHook;
+
+      buildPhase = ''
+        npm run build:static
+      '';
+
+      installPhase = ''
+        cp -r build/static $out
+      '';
+    };
+  in
+  {
+    pname = "iggy";
+    version = "0.8.0";
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "apache";
+      repo = "iggy";
+      tag = "server-${finalAttrs.version}";
+      hash = "sha256-WeqS6XVnDiTJlSs+AdOmBrQIZh5reW9YWbzm0sk34o0=";
+    };
+
+    cargoHash = "sha256-xkZ6eOtIzPdPgVDxFyPmO2KKRTaJrFRf+CALfEClb+U=";
+
+    cargoBuildFlags = [
+      "--bin=iggy"
+      "--bin=iggy-mcp"
+      "--bin=iggy-server"
+    ];
+
+    # Tests require librusty v8.
+    doCheck = false;
+
+    nativeBuildInputs = [
+      installShellFiles
+      pkg-config
+    ];
+
+    buildInputs = [ hwloc ];
+
+    preBuild = ''
+      mkdir -p web/build
+      cp -rL --no-preserve=mode ${webUI} web/build/static
+    '';
+
+    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd iggy \
+        --bash <($out/bin/iggy --generate bash) \
+        --zsh <($out/bin/iggy --generate zsh) \
+        --fish <($out/bin/iggy --generate fish)
+    '';
+
+    doInstallCheck = true;
+    nativeInstallCheckInputs = [ versionCheckHook ];
+
+    passthru = {
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--version-regex"
+          "^server-(.*)"
+        ];
+      };
+    };
+
+    meta = {
+      description = "High-performance, persistent message streaming platform";
+      homepage = "https://iggy.apache.org";
+      changelog = "https://github.com/apache/iggy/releases/tag/server-${finalAttrs.version}";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [ jpds ];
+      platforms = lib.platforms.linux;
+      mainProgram = "iggy-server";
+    };
+  }
+)
