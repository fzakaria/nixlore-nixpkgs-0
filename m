From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yanic: 1.9.0 -> 2.1.1
Date: Sat, 10 Oct 2026 21:05:04 +0000
Message-ID: <572600.patch.b03a2f882db0@nixpkgs.nixlore.dev>
In-Reply-To: <572600@nixpkgs.nixlore.dev>
References: <572600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572600/commits/b03a2f882db0a404754a701ef1021d6ef3cc45da
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yanic/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ya/yanic/package.nix b/pkgs/by-name/ya/yanic/package.nix
index 3edbca055dcb..ad682ba456a2 100644
--- a/pkgs/by-name/ya/yanic/package.nix
+++ b/pkgs/by-name/ya/yanic/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "yanic";
-  version = "1.9.0";
+  version = "2.1.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -18,13 +18,18 @@ buildGoModule (finalAttrs: {
     owner = "FreifunkBremen";
     repo = "yanic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zVe4Z/Gkhrj/Qa6oXAHDG1iJgJeEj8/STylyIBbpBoo=";
+    hash = "sha256-vTLPPwyJQTHjrIkOEa4+9cgH3lrXsCd6JWd2EFMDb0M=";
   };
 
-  vendorHash = "sha256-TcmkPBHxpmTgXNW8gPkzMpjPGCQu/HrZqAu9jDpPEjo=";
+  vendorHash = "sha256-2ebCeLLNfpsk8d89SBsaeTXvpWX1YNzo8bATCPD/Shw=";
+
+  subPackages = [
+    "."
+    "cmd"
+  ];
 
   ldflags = [
-    "-X github.com/FreifunkBremen/yanic/cmd.VERSION=${finalAttrs.version}"
+    "-X codeberg.org/FreifunkBremen/yanic/cmd.VERSION=${finalAttrs.version}"
     "-s"
     "-w"
   ];
