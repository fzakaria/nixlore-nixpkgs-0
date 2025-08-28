From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlife: drop
Date: Thu, 28 Aug 2025 08:44:08 +0000
Message-ID: <437838.patch.0cd2902e62ce@nixpkgs.nixlore.dev>
In-Reply-To: <437838@nixpkgs.nixlore.dev>
References: <437838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437838/commits/0cd2902e62ceadc7bbc21cd93fc6ee872ddd9ac0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This software package has not been updated upstream for seven years. Version 6.7.6 is the latest, and the maintainer has not made any updates since adding the package.
---
 pkgs/by-name/xl/xlife/package.nix | 36 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/xl/xlife/package.nix

diff --git a/pkgs/by-name/xl/xlife/package.nix b/pkgs/by-name/xl/xlife/package.nix
deleted file mode 100644
index e6f58c5da24a..000000000000
--- a/pkgs/by-name/xl/xlife/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchsvn,
-  xorg,
-}:
-
-stdenv.mkDerivation {
-  pname = "xlife";
-  version = "6.7.5";
-
-  src = fetchsvn {
-    url = "https://svn.code.sf.net/p/xlife-cal/xlife/trunk";
-    rev = "365";
-    sha256 = "1gadlcp32s179kd7ypxr8cymd6s060p6z4c2vnx94i8bmiw3nn8h";
-  };
-
-  nativeBuildInputs = with xorg; [
-    imake
-    gccmakedep
-  ];
-  buildInputs = [ xorg.libX11 ];
-
-  hardeningDisable = [ "format" ];
-  installPhase = ''
-    install -Dm755 xlife -t $out/bin
-    install -Dm755 lifeconv -t $out/bin
-  '';
-
-  meta = with lib; {
-    homepage = "http://litwr2.atspace.eu/xlife.php";
-    description = "Conway's Game of Life and other cellular automata, for X";
-    license = licenses.hpndSellVariant;
-    maintainers = with maintainers; [ djanatyn ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 58e7cf890438..6cc739982859 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2474,6 +2474,7 @@ mapAliases {
   xineLib = throw "'xineLib' has been renamed to/replaced by 'xine-lib'"; # Converted to throw 2024-10-17
   xineUI = throw "'xineUI' has been renamed to/replaced by 'xine-ui'"; # Converted to throw 2024-10-17
   xjump = throw "'xjump' has been removed as it is unmaintained"; # Added 2025-08-22
+  xlife = throw "xlife has been removed, because it is unmaintained"; # Added 2025-08-28
   xlsxgrep = throw "'xlsxgrep' has been dropped due to lack of maintenance."; # Added 2024-11-01
   xmlada = gnatPackages.xmlada; # Added 2024-02-25
   xmlroff = throw "'xmlroff' has been removed as it is unmaintained and broken"; # Added 2025-05-18
