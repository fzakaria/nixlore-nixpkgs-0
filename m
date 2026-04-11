From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] open-watcom-v2-unwrapped: disable strictflexarrays1 to fix build
Date: Sat, 11 Apr 2026 21:19:13 +0000
Message-ID: <509090.patch.b2546c2c8f90@nixpkgs.nixlore.dev>
In-Reply-To: <509090@nixpkgs.nixlore.dev>
References: <509090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509090/commits/b2546c2c8f909e21ce00d40139fa15b6306fbfa1
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/open-watcom/v2.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/open-watcom/v2.nix b/pkgs/development/compilers/open-watcom/v2.nix
index 177244656c29..4281495471df 100644
--- a/pkgs/development/compilers/open-watcom/v2.nix
+++ b/pkgs/development/compilers/open-watcom/v2.nix
@@ -51,6 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '-static' ""
   '';
 
+  # https://github.com/open-watcom/open-watcom-v2/issues/1608
+  hardeningDisable = [ "strictflexarrays1" ];
+
   nativeBuildInputs = lib.optionals withDocs [
     dosbox # running prebuilt WGML tool to create docs
     ghostscript
