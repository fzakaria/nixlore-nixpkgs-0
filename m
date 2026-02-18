From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/44] i3status: modernize derivation
Date: Wed, 18 Feb 2026 16:33:23 +0000
Message-ID: <491803.patch.068f03ef6f7c@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/068f03ef6f7cbbf8daad7b688fc3fa2288747143
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3status/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/i3/i3status/package.nix b/pkgs/by-name/i3/i3status/package.nix
index 48522e770e78..5d8b0fb26a1c 100644
--- a/pkgs/by-name/i3/i3status/package.nix
+++ b/pkgs/by-name/i3/i3status/package.nix
@@ -17,13 +17,13 @@
   docbook_xsl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "i3status";
   version = "2.15";
 
   src = fetchurl {
-    url = "https://i3wm.org/i3status/i3status-${version}.tar.xz";
-    sha256 = "sha256-bGf1LK5PE533ZK0cxzZWK+D5d1B5G8IStT80wG6vIgU=";
+    url = "https://i3wm.org/i3status/i3status-${finalAttrs.version}.tar.xz";
+    hash = "sha256-bGf1LK5PE533ZK0cxzZWK+D5d1B5G8IStT80wG6vIgU=";
   };
 
   separateDebugInfo = true;
@@ -54,4 +54,4 @@ stdenv.mkDerivation rec {
     mainProgram = "i3status";
   };
 
-}
+})
