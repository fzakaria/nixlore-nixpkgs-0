From: "shichirouji21" <shichirouji21@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] repoconductor: init at 1.4.0
Date: Fri, 29 May 2026 13:58:07 +0000
Message-ID: <525584.patch.070e6ca91e4b@nixpkgs.nixlore.dev>
In-Reply-To: <525584@nixpkgs.nixlore.dev>
References: <525584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525584/commits/070e6ca91e4bff2f5cb69160806965ae93556790
X-GitHub-Login: shichirouji21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/repoconductor/package.nix | 73 +++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/re/repoconductor/package.nix

diff --git a/pkgs/by-name/re/repoconductor/package.nix b/pkgs/by-name/re/repoconductor/package.nix
new file mode 100644
index 000000000000..1d4a43e6aea7
--- /dev/null
+++ b/pkgs/by-name/re/repoconductor/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  haskell,
+  haskellPackages,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+let
+  inherit (haskell.lib.compose) justStaticExecutables overrideCabal;
+
+  raw = haskellPackages.callPackage (
+    {
+      mkDerivation,
+      async,
+      base,
+      containers,
+      directory,
+      filepath,
+      mtl,
+      optparse-applicative,
+      process,
+      stm,
+      text,
+      unix,
+    }:
+    mkDerivation {
+      pname = "repoconductor";
+      version = "1.4.0";
+      src = fetchFromGitHub {
+        owner = "shichirouji21";
+        repo = "RepoConductor";
+        rev = "v1.4.0";
+        hash = "sha256-kUUxfscSwgd6xFFyWxVSzrkuyzXWIvyon6CRTZHclg8=";
+      };
+      isLibrary = false;
+      isExecutable = true;
+      executableHaskellDepends = [
+        async
+        base
+        containers
+        directory
+        filepath
+        mtl
+        optparse-applicative
+        process
+        stm
+        text
+        unix
+      ];
+      license = lib.licenses.bsd2;
+      maintainers = with lib.maintainers; [ shichirouji21 ];
+      mainProgram = "repoconductor";
+      description = "Terminal dashboard for managing multiple git repositories";
+      homepage = "https://github.com/shichirouji21/RepoConductor";
+      changelog = "https://github.com/shichirouji21/RepoConductor/blob/v1.4.0/CHANGELOG.md";
+    }
+  ) { };
+
+  withCompletions = overrideCabal (drv: {
+    buildTools = (drv.buildTools or [ ]) ++ [ installShellFiles ];
+    postInstall = (drv.postInstall or "") + ''
+      installShellCompletion --cmd repoconductor \
+        --bash $src/completions/repoconductor.bash \
+        --zsh  $src/completions/_repoconductor \
+        --fish $src/completions/repoconductor.fish
+    '';
+  }) raw;
+in
+(justStaticExecutables withCompletions).overrideAttrs (_oldAttrs: {
+  strictDeps = true;
+  __structuredAttrs = true;
+})
