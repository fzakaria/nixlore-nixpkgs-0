From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freepats: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 18:54:49 +0000
Message-ID: <595716.patch.e0439ddf1adf@nixpkgs.nixlore.dev>
In-Reply-To: <595716@nixpkgs.nixlore.dev>
References: <595716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595716/commits/e0439ddf1adf87917d3d05c74cafd05e9c1ab9d8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fr/freepats/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freepats/package.nix b/pkgs/by-name/fr/freepats/package.nix
index d1c1a97baedb..5a3cf5c0fd29 100644
--- a/pkgs/by-name/fr/freepats/package.nix
+++ b/pkgs/by-name/fr/freepats/package.nix
@@ -10,11 +10,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://freepats.zenvoid.org/freepats-${finalAttrs.version}.tar.bz2";
-    sha256 = "12iw36rd94zirll96cd5k0va7p5hxmf2shvjlhzihcmjaw8flq82";
+    hash = "sha256-AmHqEFeyMhg/pHJDLVztsNyjNpilMZMozfGT1LIZPIo=";
   };
 
   installPhase = ''mkdir "$out"; cp -r . "$out"'';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Instrument patches, for MIDI synthesizers";
     longDescription = ''
