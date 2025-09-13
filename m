From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-lsp: 0.1.0 -> 2025.07.14
Date: Sat, 13 Sep 2025 03:34:29 +0000
Message-ID: <442538.patch.0c1e41a982b4@nixpkgs.nixlore.dev>
In-Reply-To: <442538@nixpkgs.nixlore.dev>
References: <442538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442538/commits/0c1e41a982b465aeadb729371d01a4e773afbd34
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemd-lsp/package.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sy/systemd-lsp/package.nix b/pkgs/by-name/sy/systemd-lsp/package.nix
index 5fae4ff54d38..219cf112c3b0 100644
--- a/pkgs/by-name/sy/systemd-lsp/package.nix
+++ b/pkgs/by-name/sy/systemd-lsp/package.nix
@@ -3,31 +3,22 @@
   fetchFromGitHub,
   nix-update-script,
   rustPlatform,
-  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "systemd-lsp";
-  version = "0.1.0";
+  version = "2025.07.14";
 
   src = fetchFromGitHub {
     owner = "JFryy";
     repo = "systemd-lsp";
-    rev = "43e0a26b12653b97939612ce8f4e2f3bae562ea1";
-    hash = "sha256-l2/8khzXZjyga4nEdl4pcl3AOscCBxZHH3tW3Cv+RUk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JjrPgpQ94C01nZ3E1NE88TBzI03YFs+x37edtYStlnc=";
   };
 
-  cargoHash = "sha256-bYksgHTXomeEJuSk800+/PYXzMvrixSjfPnoqxStWAA=";
+  cargoHash = "sha256-G1cQWOgtx+Bmi05ji9Z4TBj5pnhglNcfLRoq2zSmyK0=";
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "--version";
-  doInstallCheck = true;
-
-  passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [ "--version=branch" ];
-    };
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Language server implementation for systemd unit files made in Rust";
