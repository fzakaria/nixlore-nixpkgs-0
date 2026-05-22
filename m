From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] inconsolata-lgc: set update script
Date: Fri, 22 May 2026 18:15:22 +0000
Message-ID: <523106.patch.a14438df6871@nixpkgs.nixlore.dev>
In-Reply-To: <523106@nixpkgs.nixlore.dev>
References: <523106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523106/commits/a14438df68712bf828f90a8b9d24fc168835e6b7
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inconsolata-lgc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/inconsolata-lgc/package.nix b/pkgs/by-name/in/inconsolata-lgc/package.nix
index 9ad9a1f7aa30..3c3e32ae26f4 100644
--- a/pkgs/by-name/in/inconsolata-lgc/package.nix
+++ b/pkgs/by-name/in/inconsolata-lgc/package.nix
@@ -6,6 +6,7 @@
   installFonts,
   ruby,
   ttfautohint-nox,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "inconsolata-lgc";
@@ -47,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Fork of Inconsolata font, with proper support of Cyrillic and Greek";
     longDescription = ''
