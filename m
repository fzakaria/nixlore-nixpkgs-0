From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] bettercap: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:26 +0000
Message-ID: <581955.patch.b3fa5367c45a@nixpkgs.nixlore.dev>
In-Reply-To: <581955@nixpkgs.nixlore.dev>
References: <581955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581955/commits/b3fa5367c45a34460ba11e731731dd2c64efa401
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bettercap/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/be/bettercap/package.nix b/pkgs/by-name/be/bettercap/package.nix
index 394cf90956a9..6ad97c667e99 100644
--- a/pkgs/by-name/be/bettercap/package.nix
+++ b/pkgs/by-name/be/bettercap/package.nix
@@ -23,8 +23,6 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-ssNGy40KMJ9P33uEGyYOer92QRS2T6DQlKaf/3XMFwQ=";
 
-  doCheck = false;
-
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libpcap
@@ -35,6 +33,8 @@ buildGoModule (finalAttrs: {
     libnetfilter_queue
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Man in the middle tool";
     longDescription = ''
@@ -45,8 +45,5 @@ buildGoModule (finalAttrs: {
     homepage = "https://www.bettercap.org/";
     license = lib.licenses.gpl3Only;
     mainProgram = "bettercap";
-    # Broken on darwin for Go toolchain > 1.22, with error:
-    # 'link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg'
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
