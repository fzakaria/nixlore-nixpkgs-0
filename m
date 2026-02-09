From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] iroh-ssh: fix eval
Date: Mon, 09 Feb 2026 00:13:37 +0000
Message-ID: <488529.patch.cb7f0597e7f5@nixpkgs.nixlore.dev>
In-Reply-To: <488529@nixpkgs.nixlore.dev>
References: <488529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488529/commits/cb7f0597e7f5665d5d6e2ede2344b5eb3d5903e4
X-GitHub-Login: LukeDSchenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/iroh-ssh/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ir/iroh-ssh/package.nix b/pkgs/by-name/ir/iroh-ssh/package.nix
index 7d904499ff74..e812a167c610 100644
--- a/pkgs/by-name/ir/iroh-ssh/package.nix
+++ b/pkgs/by-name/ir/iroh-ssh/package.nix
@@ -1,9 +1,7 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitHub,
-  autoAddDriverRunpath,
   installShellFiles,
   writableTmpDirAsHomeHook,
   versionCheckHook,
@@ -24,7 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-KZu4HA5E9R4sdBW5cdhyA5E2bo2YN2TPSKDlJuzDGnU=";
 
   nativeBuildInputs = [
-    autoAddDriverRunpath
     installShellFiles
   ];
 
@@ -41,12 +38,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   meta = {
-    description = "ssh without ip";
+    description = "SSH to any machine without IP";
     homepage = "https://github.com/rustonbsd/iroh-ssh";
-    maintainers = "LukeDSchenk";
+    maintainers = with lib.maintainers; [ luke ];
     license = lib.licenses.mit;
     mainProgram = "iroh-ssh";
   };
 })
-
-
