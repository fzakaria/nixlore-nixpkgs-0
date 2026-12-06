From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] openafs: Avoid deprecated substituteInPlace --replace
Date: Sun, 06 Dec 2026 22:05:24 +0000
Message-ID: <598487.patch.59b190e9b124@nixpkgs.nixlore.dev>
In-Reply-To: <598487@nixpkgs.nixlore.dev>
References: <598487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598487/commits/59b190e9b124090f2d103b134925a9fe6b3ce3ec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 87a967d7eda5efbb43016e9047da7db586fba4ff)
---
 pkgs/by-name/op/openafs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openafs/package.nix b/pkgs/by-name/op/openafs/package.nix
index d53f14d86925..45f8691345ac 100644
--- a/pkgs/by-name/op/openafs/package.nix
+++ b/pkgs/by-name/op/openafs/package.nix
@@ -71,8 +71,8 @@ stdenv.mkDerivation {
 
   preConfigure = ''
     patchShebangs .
-    for i in ./doc/xml/{AdminGuide,QuickStartUnix,UserGuide}/*.xml; do
-      substituteInPlace "''${i}" --replace "http://www.oasis-open.org/docbook/xml/4.3/docbookx.dtd" \
+    for i in ./doc/xml/{AdminGuide,QuickStartUnix,UserGuide}/*000.xml; do
+      substituteInPlace "''${i}" --replace-fail "http://www.oasis-open.org/docbook/xml/4.3/docbookx.dtd" \
         "${docbook_xml_dtd_43}/xml/dtd/docbook/docbookx.dtd"
     done
 
