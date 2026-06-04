From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] goredo: remove redundant optional
Date: Thu, 04 Jun 2026 09:30:11 +0000
Message-ID: <527897.patch.09aa52210c0f@nixpkgs.nixlore.dev>
In-Reply-To: <527897@nixpkgs.nixlore.dev>
References: <527897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527897/commits/09aa52210c0fd0152f19efe58e827e5315c97450
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nativeCheckInputs already depend on doCheck
---
 pkgs/by-name/go/goredo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goredo/package.nix b/pkgs/by-name/go/goredo/package.nix
index b9e0adfd1548..b8637f3951ab 100644
--- a/pkgs/by-name/go/goredo/package.nix
+++ b/pkgs/by-name/go/goredo/package.nix
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ zstd ];
 
-  nativeCheckInputs = lib.optionals finalAttrs.finalPackage.doCheck [
+  nativeCheckInputs =  [
     python3
     perl
   ];
