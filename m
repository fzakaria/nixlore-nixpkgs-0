From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/53] gnfc: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:22 +0000
Message-ID: <598188.patch.9922036f2c1b@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/9922036f2c1b8321f3fad59d3a87e6c26fe485c4
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnfc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gn/gnfc/package.nix b/pkgs/by-name/gn/gnfc/package.nix
index 1f78d0cb3773..968cd49776d3 100644
--- a/pkgs/by-name/gn/gnfc/package.nix
+++ b/pkgs/by-name/gn/gnfc/package.nix
@@ -12,6 +12,7 @@
   glib,
   gtk4,
   libadwaita,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -61,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "NFC tag reader/writer using neard D-Bus interface";
     homepage = "https://salsa.debian.org/manut/gnfc";
