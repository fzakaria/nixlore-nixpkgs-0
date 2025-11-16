From: "ritishDas" <ritishdas116@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] added astm description and finalAttrs:{}
Date: Sun, 16 Nov 2025 17:38:48 +0000
Message-ID: <462308.patch.1f5ee42f0292@nixpkgs.nixlore.dev>
In-Reply-To: <462308@nixpkgs.nixlore.dev>
References: <462308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462308/commits/1f5ee42f0292d97b0cbfb28ea525e5eed28ff5d5
X-GitHub-Login: ritishDas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/as/astm/package.nix b/pkgs/by-name/as/astm/package.nix
index 4223b4ae1da0..ea651f41f79f 100644
--- a/pkgs/by-name/as/astm/package.nix
+++ b/pkgs/by-name/as/astm/package.nix
@@ -5,14 +5,14 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "astm";
   version = "1.0";
 
   src = fetchFromGitHub {
     owner = "ritishDas";
-    rev = "ff213b8e42f793ef67821ad9834c07293946c475";
     repo = "astm";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ZBg2MHAD5CVzaG4kwO447I78x/ZZKoJw/6ZFYp5EW9w=";
   };
 
@@ -34,10 +34,10 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    description = "Asset Manager (astm)";
+    description = "Asset Manager (astm) is a asset manager to store components in your device kinda like a mini personal shadcn/ui.";
     homepage = "https://github.com/ritishDas/astm";
     license = lib.licenses.mit; # or whatever applies
     maintainers = with lib.maintainers; [ ritishDas ];
     platforms = lib.platforms.linux;
   };
-}
+})
