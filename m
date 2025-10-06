From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hugin: drop autopanosiftc dependency
Date: Mon, 06 Oct 2025 05:19:09 +0000
Message-ID: <449025.patch.60672c7f00b9@nixpkgs.nixlore.dev>
In-Reply-To: <449025@nixpkgs.nixlore.dev>
References: <449025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449025/commits/60672c7f00b9ad985a85a524027ce5f379aae9c6
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usage of autopanosiftc is considered deprecated by upstream since 2011 [1] in
favour of a built-in tool. Remove the dependency.

[1] https://hugin.sourceforge.io/releases/2011.0.0/en.shtml#:~:text=Control%20point%20generators
---
 pkgs/applications/graphics/hugin/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/graphics/hugin/default.nix b/pkgs/applications/graphics/hugin/default.nix
index 8ecd6eb98a25..f5b4d5509a23 100644
--- a/pkgs/applications/graphics/hugin/default.nix
+++ b/pkgs/applications/graphics/hugin/default.nix
@@ -6,7 +6,6 @@
   gnumake,
   makeWrapper,
   pkg-config,
-  autopanosiftc,
   boost,
   cairo,
   enblend-enfuse,
@@ -86,7 +85,6 @@ stdenv.mkDerivation rec {
   postInstall = ''
     for p in $out/bin/*; do
       wrapProgram "$p" \
-        --suffix PATH : ${autopanosiftc}/bin \
         --suffix PATH : ${enblend-enfuse}/bin \
         --suffix PATH : ${gnumake}/bin \
         --suffix PATH : ${perlPackages.ImageExifTool}/bin
