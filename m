From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] xst: add update script
Date: Thu, 24 Jul 2025 02:08:20 +0000
Message-ID: <427942.patch.d01eaee630ed@nixpkgs.nixlore.dev>
In-Reply-To: <427942@nixpkgs.nixlore.dev>
References: <427942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427942/commits/d01eaee630edbaf5c0cdef20189383d37babdd0c
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xst/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xs/xst/package.nix b/pkgs/by-name/xs/xst/package.nix
index 1699ab5c2d69..8a089ac6ee85 100644
--- a/pkgs/by-name/xs/xst/package.nix
+++ b/pkgs/by-name/xs/xst/package.nix
@@ -8,6 +8,7 @@
   libXft,
   ncurses,
   pkg-config,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     "PREFIX=$(out)"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/gnotclub/xst";
     description = "Simple terminal fork that can load config from Xresources";
