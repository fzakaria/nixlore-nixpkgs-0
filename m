From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashpump: fix dead src url
Date: Sun, 21 Dec 2025 10:32:16 +0000
Message-ID: <472928.patch.d8a48086e4e4@nixpkgs.nixlore.dev>
In-Reply-To: <472928@nixpkgs.nixlore.dev>
References: <472928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472928/commits/d8a48086e4e426f914527afa7221c8019e28d75a
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashpump/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ha/hashpump/package.nix b/pkgs/by-name/ha/hashpump/package.nix
index e894380898b9..d5f861b4b43d 100644
--- a/pkgs/by-name/ha/hashpump/package.nix
+++ b/pkgs/by-name/ha/hashpump/package.nix
@@ -1,6 +1,6 @@
 {
   stdenv,
-  fetchFromGitHub,
+  fetchzip,
   openssl,
   lib,
 }:
@@ -9,10 +9,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "hashpump";
   version = "1.2.0";
 
-  src = fetchFromGitHub {
-    owner = "bwall";
-    repo = "HashPump";
-    rev = "v${finalAttrs.version}";
+  # Github repository got removed
+  src = fetchzip {
+    url = "https://web.archive.org/web/20201018005212/https://github.com/bwall/HashPump/archive/v1.20.tar.gz";
     hash = "sha256-xL/1os17agwFtdq0snS3ZJzwJhk22ujxfWLH65IMMEM=";
   };
 
