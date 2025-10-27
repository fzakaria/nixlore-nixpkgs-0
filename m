From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] eid-mw: use `finalAttrs` pattern
Date: Mon, 27 Oct 2025 22:09:32 +0000
Message-ID: <456307.patch.7358ea8e2549@nixpkgs.nixlore.dev>
In-Reply-To: <456307@nixpkgs.nixlore.dev>
References: <456307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456307/commits/7358ea8e2549257e08c3b55b3dcdc4d163233c01
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eid-mw/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ei/eid-mw/package.nix b/pkgs/by-name/ei/eid-mw/package.nix
index dc50a7de3d05..0dd756c2ece0 100644
--- a/pkgs/by-name/ei/eid-mw/package.nix
+++ b/pkgs/by-name/ei/eid-mw/package.nix
@@ -20,7 +20,7 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "eid-mw";
   # NOTE: Don't just blindly update to the latest version/tag. Releases are always for a specific OS.
   version = "5.1.25";
@@ -28,12 +28,12 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "Fedict";
     repo = "eid-mw";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-LdOfwgRGyNK+a4SByClPgH9SrDeCdnhI9sLO7agsNsA=";
   };
 
   postPatch = ''
-    sed 's@m4_esyscmd_s(.*,@[${version}],@' -i configure.ac
+    sed 's@m4_esyscmd_s(.*,@[${finalAttrs.version}],@' -i configure.ac
     substituteInPlace configure.ac \
       --replace-fail 'p11kitcfdir=""' 'p11kitcfdir="'$out/share/p11-kit/modules'"'
   '';
@@ -127,4 +127,4 @@ stdenv.mkDerivation rec {
       chvp
     ];
   };
-}
+})
