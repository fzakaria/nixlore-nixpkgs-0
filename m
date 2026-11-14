From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ipinfo: migrate to finalAttrs
Date: Sat, 14 Nov 2026 15:40:43 +0000
Message-ID: <588240.patch.071eed4f8094@nixpkgs.nixlore.dev>
In-Reply-To: <588240@nixpkgs.nixlore.dev>
References: <588240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588240/commits/071eed4f809429f5a2ab1434969989f00d1b0465
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipinfo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ip/ipinfo/package.nix b/pkgs/by-name/ip/ipinfo/package.nix
index 7eec4d014014..e5d8abbe339a 100644
--- a/pkgs/by-name/ip/ipinfo/package.nix
+++ b/pkgs/by-name/ip/ipinfo/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "ipinfo";
   version = "3.3.4";
 
   src = fetchFromGitHub {
     owner = "ipinfo";
     repo = "cli";
-    tag = "${pname}-${version}";
+    tag = "${finalAttrs.pname}-${finalAttrs.version}";
     hash = "sha256-tE174q8eV37N5+Vh/dNb82iM5X1HEk06ObmzuJw+dQs=";
   };
 
@@ -23,8 +23,8 @@ buildGoModule rec {
   meta = {
     description = "Command Line Interface for the IPinfo API";
     homepage = "https://github.com/ipinfo/cli";
-    changelog = "https://github.com/ipinfo/cli/releases/tag/ipinfo-${version}";
+    changelog = "https://github.com/ipinfo/cli/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
