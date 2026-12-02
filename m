From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] goose-cli: update goose-desktop in updateScript
Date: Wed, 02 Dec 2026 09:46:50 +0000
Message-ID: <596523.patch.d33a20d9de72@nixpkgs.nixlore.dev>
In-Reply-To: <596523@nixpkgs.nixlore.dev>
References: <596523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596523/commits/d33a20d9de722806936bce32828d6ff6fdc42e59
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goose-cli/package.nix     | 12 +++++++++++-
 pkgs/by-name/go/goose-desktop/package.nix |  1 +
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index b4e01a869342..835f26f96684 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -15,6 +15,7 @@
   zstd,
   versionCheckHook,
   nix-update-script,
+  _experimental-update-script-combinators,
   llvmPackages,
   makeWrapper,
 
@@ -104,7 +105,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script { })
+    (nix-update-script {
+      attrPath = "goose-desktop";
+      extraArgs = [
+        "--version=skip"
+        "--no-src"
+      ];
+    })
+  ];
 
   meta = {
     description = "Open-source, extensible AI agent that goes beyond code suggestions - install, execute, edit, and test with any LLM";
diff --git a/pkgs/by-name/go/goose-desktop/package.nix b/pkgs/by-name/go/goose-desktop/package.nix
index cec172c329eb..258d19ab48dd 100644
--- a/pkgs/by-name/go/goose-desktop/package.nix
+++ b/pkgs/by-name/go/goose-desktop/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
+    # Updated by the goose-cli's passthru.updateScript, bump it together with goose-cli
     hash = "sha256-114Qev05fu6a1ne5XgBMqhrkDgGD9lCcvbW2IbFQ5ms=";
   };
 
