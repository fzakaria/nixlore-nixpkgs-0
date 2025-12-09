From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] veikk-linux-driver-gui: modernise
Date: Tue, 09 Dec 2025 03:32:40 +0000
Message-ID: <469165.patch.e37d8ba012b9@nixpkgs.nixlore.dev>
In-Reply-To: <469165@nixpkgs.nixlore.dev>
References: <469165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469165/commits/e37d8ba012b9e1952248af38010ac05a7075543d
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ve/veikk-linux-driver-gui/package.nix      | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ve/veikk-linux-driver-gui/package.nix b/pkgs/by-name/ve/veikk-linux-driver-gui/package.nix
index 8e3673cabf71..2d93bbf90683 100644
--- a/pkgs/by-name/ve/veikk-linux-driver-gui/package.nix
+++ b/pkgs/by-name/ve/veikk-linux-driver-gui/package.nix
@@ -5,15 +5,15 @@
   libsForQt5,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "veikk-linux-driver-gui";
   version = "2.0";
 
   src = fetchFromGitHub {
     owner = "jlam55555";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "02g1q79kwjlzg95w38a1d7nxvcry8xcsvhax2js4c7xqvzhkki5j";
+    repo = "veikk-linux-driver-gui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ssQ54d+4H0a0FF3BrVlHPrPd7WlBocFLep9KPtPB4Qk=";
   };
 
   nativeBuildInputs = [
@@ -30,12 +30,12 @@ stdenv.mkDerivation rec {
     cp veikk-linux-driver-gui $out/bin
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Configuration tool for the VEIKK Linux driver";
     homepage = "https://github.com/jlam55555/veikk-linux-driver-gui/";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ nicbk ];
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.nicbk ];
     mainProgram = "veikk-linux-driver-gui";
   };
-}
+})
