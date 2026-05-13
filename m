From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-file-transfer: 4.5 -> 4.5-unstable-2026-04-17
Date: Wed, 13 May 2026 06:30:47 +0000
Message-ID: <519660.patch.0fe7871c8a20@nixpkgs.nixlore.dev>
In-Reply-To: <519660@nixpkgs.nixlore.dev>
References: <519660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519660/commits/0fe7871c8a20a200a13a4a3eba6ad010ccfd215c
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to unreleased version for recent fixes, especially to fix the build on Darwin
---
 pkgs/by-name/an/android-file-transfer/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/android-file-transfer/package.nix b/pkgs/by-name/an/android-file-transfer/package.nix
index f49f0790a878..850e6de13536 100644
--- a/pkgs/by-name/an/android-file-transfer/package.nix
+++ b/pkgs/by-name/an/android-file-transfer/package.nix
@@ -11,13 +11,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "android-file-transfer";
-  version = "4.5";
+  version = "4.5-unstable-2026-04-17";
 
   src = fetchFromGitHub {
     owner = "whoozle";
     repo = "android-file-transfer-linux";
-    tag = "v${finalAttrs.version}";
-    sha256 = "sha256-G+ErwZ/F8Cl8WLSzC+5LrEWWqNZL3xDMBvx/gjkgAXk=";
+    # tag = "v${finalAttrs.version}";
+    # Switch to unreleased version for recent fixes, especially to fix the build on Darwin
+    # https://github.com/whoozle/android-file-transfer-linux/pull/360
+    # TODO: Switch back when the next version releases
+    rev = "88926930db41238c7b4d7237fc5849b9586cc7b8";
+    sha256 = "sha256-rk1QXq8JiLRZu+dz9HvWkOj5JyaLMXzTybByl46obE8=";
   };
 
   patches = [ ./darwin-dont-vendor-dependencies.patch ];
