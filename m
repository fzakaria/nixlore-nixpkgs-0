From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ec2-metadata-mock: 1.12.0 -> 1.13.0
Date: Mon, 15 Jun 2026 17:24:02 +0000
Message-ID: <532034.patch.a1437743ad03@nixpkgs.nixlore.dev>
In-Reply-To: <532034@nixpkgs.nixlore.dev>
References: <532034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532034/commits/a1437743ad033be195d83f92fd8ca29d3c92c535
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ec2-metadata-mock/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ec/ec2-metadata-mock/package.nix b/pkgs/by-name/ec/ec2-metadata-mock/package.nix
index 9b278f4ec48d..e95085dbe2ab 100644
--- a/pkgs/by-name/ec/ec2-metadata-mock/package.nix
+++ b/pkgs/by-name/ec/ec2-metadata-mock/package.nix
@@ -6,20 +6,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "ec2-metadata-mock";
-  version = "1.12.0";
+  version = "1.13.0";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "amazon-ec2-metadata-mock";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-8X6LBGo496fG0Chhvg3jAaUF6mp8psCzHd+Es75z27Y=";
+    hash = "sha256-gqzROHfwhd3i1GWSp58dBKjS1EU7Xu0Fqbzv2PoLaF8=";
   };
 
-  vendorHash = "sha256-jRJX4hvfRuhR5TlZe7LsXaOlUCwmQGem2QKlX3vuk8c=";
+  vendorHash = "sha256-Px4vhFW1mhXbBuPbxEpukmeLZewF7zooOXKxL8sEFLU=";
 
-  postInstall = ''
-    mv $out/bin/{cmd,ec2-metadata-mock}
-  '';
+  subPackages = [ "cmd/ec2-metadata-mock" ];
 
   meta = {
     description = "Amazon EC2 Metadata Mock";
