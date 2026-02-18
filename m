From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/44] wmfocus: modernize derivation
Date: Wed, 18 Feb 2026 16:33:31 +0000
Message-ID: <491803.patch.ee92e34e1cc2@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/ee92e34e1cc2a8f7514d705e88932c0b074f0154
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wmfocus/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wm/wmfocus/package.nix b/pkgs/by-name/wm/wmfocus/package.nix
index 3f4740a37df2..82c44e5ca616 100644
--- a/pkgs/by-name/wm/wmfocus/package.nix
+++ b/pkgs/by-name/wm/wmfocus/package.nix
@@ -10,15 +10,15 @@
   libxkbcommon,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wmfocus";
   version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "svenstaro";
     repo = "wmfocus";
-    rev = "v${version}";
-    sha256 = "sha256-94MgE2j8HaS8IyzHEDtoqTls2A8xD96v2iAFx9XfMcw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-94MgE2j8HaS8IyzHEDtoqTls2A8xD96v2iAFx9XfMcw=";
   };
 
   cargoHash = "sha256-tYzJS/ApjGuvNnGuBEVr54AGcEmDhG9HtirZvtmNslY=";
@@ -47,4 +47,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = [ ];
     platforms = lib.platforms.linux;
   };
-}
+})
