From: "er0k" <er0k@er0k.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aws-vault: 7.2.0 -> 7.7.5, switch to maintained fork
Date: Wed, 22 Oct 2025 23:02:59 +0000
Message-ID: <454705.patch.0b0687eb8986@nixpkgs.nixlore.dev>
In-Reply-To: <454705@nixpkgs.nixlore.dev>
References: <454705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454705/commits/0b0687eb89862c86889212d43ef5a7193c46083d
X-GitHub-Login: er0k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/issues/454530

see also:
- https://github.com/Homebrew/homebrew-core/pull/226185
- https://github.com/99designs/aws-vault/issues/1269
- https://github.com/99designs/aws-vault/pull/1270
- https://github.com/ByteNess/aws-vault/releases
---
 pkgs/by-name/aw/aws-vault/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/aw/aws-vault/package.nix b/pkgs/by-name/aw/aws-vault/package.nix
index 4a84309316c6..1b8f289f9c3e 100644
--- a/pkgs/by-name/aw/aws-vault/package.nix
+++ b/pkgs/by-name/aw/aws-vault/package.nix
@@ -9,16 +9,17 @@
 }:
 buildGoModule rec {
   pname = "aws-vault";
-  version = "7.2.0";
+  version = "7.7.5";
 
   src = fetchFromGitHub {
-    owner = "99designs";
+    owner = "ByteNess";
     repo = "aws-vault";
     rev = "v${version}";
-    hash = "sha256-Qs4vxFgehWQYYECBGBSU8YI/BHLwOQUO5wBlNEUzD7c=";
+    hash = "sha256-K91GNyvtjDO6UMU9cC+TbUdMWdXrPlKLU8u5cbEMdRA=";
   };
 
-  vendorHash = "sha256-4bJKDEZlO0DzEzTQ7m+SQuzhe+wKmL6wLueqgSz/46s=";
+  proxyVendor = true;
+  vendorHash = "sha256-3AL3vjKqzjrzgPrLLwIgWpn1hRB6soTMbaRly/fvziA=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -55,8 +56,11 @@ buildGoModule rec {
   meta = with lib; {
     description = "Vault for securely storing and accessing AWS credentials in development environments";
     mainProgram = "aws-vault";
-    homepage = "https://github.com/99designs/aws-vault";
+    homepage = "https://github.com/ByteNess/aws-vault";
     license = licenses.mit;
-    maintainers = with maintainers; [ zimbatm ];
+    maintainers = with maintainers; [
+      zimbatm
+      er0k
+    ];
   };
 }
