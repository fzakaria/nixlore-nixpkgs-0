From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] la-capitaine-icon-theme: fix dangling symlinks
Date: Sat, 08 Nov 2025 17:03:57 +0000
Message-ID: <459809.patch.795f9c30c577@nixpkgs.nixlore.dev>
In-Reply-To: <459809@nixpkgs.nixlore.dev>
References: <459809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459809/commits/795f9c30c577bb5d1ea70e0f3bc362b3cbbd117f
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/la-capitaine-icon-theme/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/icons/la-capitaine-icon-theme/default.nix b/pkgs/data/icons/la-capitaine-icon-theme/default.nix
index 05d115b2be91..bf0df6858f0c 100644
--- a/pkgs/data/icons/la-capitaine-icon-theme/default.nix
+++ b/pkgs/data/icons/la-capitaine-icon-theme/default.nix
@@ -15,8 +15,8 @@ stdenvNoCC.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "keeferrourke";
     repo = "la-capitaine-icon-theme";
-    rev = "v${version}";
-    sha256 = "0id2dddx6rl71472l47vafx968wnklmq6b980br68w82kcvqczzs";
+    tag = "v${version}";
+    hash = "sha256-+n+GN5sCcWTyAigtgyudliOTulP7ECoOCYdm01trokU=";
   };
 
   propagatedBuildInputs = [
@@ -40,6 +40,7 @@ stdenvNoCC.mkDerivation rec {
     mkdir -p $out/share/icons/$pname
     cp -a * $out/share/icons/$pname
     rm $out/share/icons/$pname/{configure,COPYING,LICENSE,*.md}
+    cp "$out/share/icons/$pname/places/scalable/"distributor-logo-{archlinux,debian,kubuntu}.svg "$out/share/icons/$pname/apps/scalable/"
     runHook postInstall
   '';
 
