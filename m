From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] networkmanager_strongswan: apply patch for CVE-2025-9615
Date: Sat, 03 Jan 2026 20:22:43 +0000
Message-ID: <476689.patch.b68cf95a632d@nixpkgs.nixlore.dev>
In-Reply-To: <476689@nixpkgs.nixlore.dev>
References: <476689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476689/commits/b68cf95a632df176bdc6ca72266c721d9908ef05
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: package has already advanced to the next major version on unstable
---
 pkgs/by-name/ne/networkmanager_strongswan/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ne/networkmanager_strongswan/package.nix b/pkgs/by-name/ne/networkmanager_strongswan/package.nix
index 1f19a10087c1..8c458b153536 100644
--- a/pkgs/by-name/ne/networkmanager_strongswan/package.nix
+++ b/pkgs/by-name/ne/networkmanager_strongswan/package.nix
@@ -22,6 +22,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-jL8kf63MsCbTTvYn1M7YbpUOMXPl2h/ZY7Rpz2rAr34=";
   };
 
+  patches = [
+    (fetchurl {
+      url = "https://download.strongswan.org/security/CVE-2025-9615/NetworkManager-strongswan-1.5.0-1.6.3_nm_credential_access.patch";
+      hash = "sha256-gqpFRHeIkg9sNZ5yDjdQTSB0NqpwLzqoZPoqDoFYIZ0=";
+    })
+  ];
+
   nativeBuildInputs = [
     intltool
     pkg-config
