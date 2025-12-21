From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] fetchurl: mirrorList: simplify expression
Date: Sun, 21 Dec 2025 16:04:07 +0000
Message-ID: <472992.patch.270ee9e19b1c@nixpkgs.nixlore.dev>
In-Reply-To: <472992@nixpkgs.nixlore.dev>
References: <472992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472992/commits/270ee9e19b1cc1daf31a0aed0d9fc6c765d4c1fd
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
---
 pkgs/build-support/fetchurl/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 7747a3a8f0fe..3e16efd619a2 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -227,11 +227,7 @@ lib.extendMkDerivation {
         let
           mirrorSplit = lib.match "mirror://([[:alpha:]]+)/(.+)" url;
           mirrorName = lib.head mirrorSplit;
-          mirrorList =
-            if lib.hasAttr mirrorName mirrors then
-              mirrors."${mirrorName}"
-            else
-              throw "unknown mirror:// site ${mirrorName}";
+          mirrorList = mirrors."${mirrorName}" or (throw "unknown mirror:// site ${mirrorName}");
         in
         if mirrorSplit == null || mirrorName == null then
           url
