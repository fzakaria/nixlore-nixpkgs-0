From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashlabel-yxwl: use fetchurl
Date: Sun, 28 Sep 2025 17:31:55 +0000
Message-ID: <446949.patch.b14189ace8af@nixpkgs.nixlore.dev>
In-Reply-To: <446949@nixpkgs.nixlore.dev>
References: <446949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446949/commits/b14189ace8af16f65b47c6abb234c534d4ca51dd
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The redirect from https://flashlabel.net/YXWL-A4driver-linux has changed
to a destination that can be fetched:

    -Location: https://e.pcloud.link/publink/show?code=XZcYkwZR1fEBmQoxsFqwvNI7fCUQ7IisTky
    +Location: https://cdn.shopify.com/s/files/1/0771/1984/8732/files/A4_Linux_Driver_Ver1.2.1.run?v=1759030416
---
 pkgs/by-name/fl/flashlabel-yxwl/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fl/flashlabel-yxwl/package.nix b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
index b862bfd7cb38..3ead437bc726 100644
--- a/pkgs/by-name/fl/flashlabel-yxwl/package.nix
+++ b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
@@ -1,20 +1,17 @@
 {
   autoPatchelfHook,
   cups,
+  fetchurl,
   lib,
-  requireFile,
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "flashlabel-yxwl";
   version = "1.2.1";
 
-  # The source URL currently redirects through “pCloud”, a file storage service
-  # that resists direct downloads.
-  src = requireFile {
-    name = "A4_Linux_Driver_Ver${version}.run";
-    url = "https://flashlabel.net/YXWL-A4driver-linux";
+  src = fetchurl {
+    url = "https://cdn.shopify.com/s/files/1/0771/1984/8732/files/A4_Linux_Driver_Ver1.2.1.run";
     hash = "sha256-qkc3NJ1dK0nJf+Q7xL7f1/+X0COWSWMEbH4luzaFARc=";
   };
 
