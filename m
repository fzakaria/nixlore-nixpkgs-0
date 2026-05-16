From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmenu: set strictDeps, structuredAttrs
Date: Sat, 16 May 2026 08:45:48 +0000
Message-ID: <520763.patch.889209d69ccb@nixpkgs.nixlore.dev>
In-Reply-To: <520763@nixpkgs.nixlore.dev>
References: <520763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520763/commits/889209d69ccbd22f24c4dc9f70502af549c7bded
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/dm/dmenu/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
index 0ad19f9047ff..4a51601f3235 100644
--- a/pkgs/by-name/dm/dmenu/package.nix
+++ b/pkgs/by-name/dm/dmenu/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  bash,
   fontconfig,
   libx11,
   libxinerama,
@@ -20,12 +21,16 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "dmenu";
   version = "5.4";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchzip {
     url = "https://dl.suckless.org/tools/dmenu-${finalAttrs.version}.tar.gz";
     hash = "sha256-6bFq3Pj3cuZqLR0pkoJyfx3CDWmmSqkDoEVptMfej7g=";
   };
 
   buildInputs = [
+    bash
     fontconfig
     libx11
     libxinerama
