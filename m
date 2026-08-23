From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mapcidr: modernize
Date: Sun, 23 Aug 2026 09:37:23 +0000
Message-ID: <555698.patch.18ebb49e8901@nixpkgs.nixlore.dev>
In-Reply-To: <555698@nixpkgs.nixlore.dev>
References: <555698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555698/commits/18ebb49e890128f9c24ca2e51987bb5a982fd82b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapcidr/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mapcidr/package.nix b/pkgs/by-name/ma/mapcidr/package.nix
index d31c70fbccb0..80057752f5d3 100644
--- a/pkgs/by-name/ma/mapcidr/package.nix
+++ b/pkgs/by-name/ma/mapcidr/package.nix
@@ -8,6 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "mapcidr";
   version = "1.1.97";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "mapcidr";
@@ -18,10 +20,13 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-4gzxKmnl8MOPcdzkwhReZ/cfbjfICY9kxousveoHYR0=";
 
   modRoot = ".";
+
   subPackages = [
     "cmd/mapcidr"
   ];
 
+  ldflags = [ "-s" ];
+
   meta = {
     description = "Small utility program to perform multiple operations for a given subnet/CIDR ranges";
     longDescription = ''
@@ -29,7 +34,7 @@ buildGoModule (finalAttrs: {
       operations, it can be used both as a library and as independent CLI tool.
     '';
     homepage = "https://github.com/projectdiscovery/mapcidr";
-    changelog = "https://github.com/projectdiscovery/mapcidr/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/projectdiscovery/mapcidr/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hanemile ];
     mainProgram = "mapcidr";
