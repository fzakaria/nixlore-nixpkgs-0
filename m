From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reposurgeon: 4.26 -> 5.3
Date: Sat, 18 Oct 2025 06:00:04 +0000
Message-ID: <453133.patch.d3f08f68772f@nixpkgs.nixlore.dev>
In-Reply-To: <453133@nixpkgs.nixlore.dev>
References: <453133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453133/commits/d3f08f68772f74a51119804077edfa352fc5c2c7
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reposurgeon/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/reposurgeon/package.nix b/pkgs/by-name/re/reposurgeon/package.nix
index aec51ab75d22..4d4533d640be 100644
--- a/pkgs/by-name/re/reposurgeon/package.nix
+++ b/pkgs/by-name/re/reposurgeon/package.nix
@@ -4,24 +4,32 @@
   buildGoModule,
   asciidoctor,
   ruby,
+  which,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "reposurgeon";
-  version = "4.26";
+  version = "5.3";
 
   src = fetchurl {
-    url = "http://www.catb.org/~esr/reposurgeon/reposurgeon-${version}.tar.xz";
-    sha256 = "sha256-FuL5pvIM468hEm6rUBKGW6+WlYv4DPHNnpwpRGzMwlY=";
+    url = "http://www.catb.org/~esr/reposurgeon/reposurgeon-${finalAttrs.version}.tar.xz";
+    hash = "sha256-XEPpZyBlTfLGtFQSCHND8OrIPB6ml8HDdg0DSvnmWh8=";
   };
 
-  vendorHash = "sha256-QpgRCnsOOZujE405dCe+PYg/zNkqnrfZFfbBFo7adjY=";
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "./repocutter -q docgen >cuttercommands.inc" 'echo "/* skipped */" >cuttercommands.inc' \
+      --replace-fail "./repotool docgen >toolcommands.inc" 'echo "/* skipped */" >toolcommands.inc'
+  '';
+
+  vendorHash = "sha256-4bNhAWkO84imCaBzjBxNCOzG2A/z4lhqvu51wF2GVUo=";
 
   subPackages = [ "." ];
 
   nativeBuildInputs = [
     asciidoctor
     ruby
+    which
   ];
 
   postBuild = ''
@@ -40,4 +48,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ dfoxfranke ];
     platforms = lib.platforms.all;
   };
-}
+})
