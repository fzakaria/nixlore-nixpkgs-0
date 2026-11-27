From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telemt: use finalAttrs
Date: Fri, 27 Nov 2026 15:55:10 +0000
Message-ID: <594238.patch.008d01b636e5@nixpkgs.nixlore.dev>
In-Reply-To: <594238@nixpkgs.nixlore.dev>
References: <594238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594238/commits/008d01b636e5076aca8343f50aa409029dfe6f16
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telemt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/telemt/package.nix b/pkgs/by-name/te/telemt/package.nix
index fb5b9aa379d0..7f91746d5cbc 100644
--- a/pkgs/by-name/te/telemt/package.nix
+++ b/pkgs/by-name/te/telemt/package.nix
@@ -5,14 +5,14 @@
   pkg-config,
   aws-lc,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "telemt";
   version = "3.5.7";
 
   src = fetchFromGitHub {
     owner = "telemt";
     repo = "telemt";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-5oIJDwnCRiKQjUZ7jzeOXyiF/IZAVdetUhIwIPlI49A=";
   };
 
@@ -41,4 +41,4 @@ rustPlatform.buildRustPackage rec {
       fullName = "Telemt Public License 3";
     };
   };
-}
+})
