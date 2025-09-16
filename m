From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remotebox: drop
Date: Tue, 16 Sep 2025 21:45:25 +0000
Message-ID: <443574.patch.9105607a321d@nixpkgs.nixlore.dev>
In-Reply-To: <443574@nixpkgs.nixlore.dev>
References: <443574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443574/commits/9105607a321d7a44f13fe0b03488c63f35642bd0
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remotebox/package.nix | 56 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/by-name/re/remotebox/package.nix

diff --git a/pkgs/by-name/re/remotebox/package.nix b/pkgs/by-name/re/remotebox/package.nix
deleted file mode 100644
index 68f3ae90709e..000000000000
--- a/pkgs/by-name/re/remotebox/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  perl,
-  perlPackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "remotebox";
-  version = "3.6";
-
-  src = fetchurl {
-    url = "http://remotebox.knobgoblin.org.uk/downloads/RemoteBox-${version}.tar.bz2";
-    sha256 = "sha256-e9qDNKdfLOOlml/8BHuSBIGNbh2eO5H4OmBuANtPXvs=";
-  };
-
-  buildInputs = with perlPackages; [
-    perl
-    Glib
-    Gtk2
-    Pango
-    SOAPLite
-  ];
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir -pv $out/bin
-
-    substituteInPlace remotebox --replace "\$Bin/" "\$Bin/../"
-    install -v -t $out/bin remotebox
-    wrapProgram $out/bin/remotebox --prefix PERL5LIB : $PERL5LIB
-
-    cp -av docs/ share/ $out
-
-    mkdir -pv $out/share/applications
-    cp -pv packagers-readme/*.desktop $out/share/applications
-  '';
-
-  meta = with lib; {
-    description = "VirtualBox client with remote management";
-    homepage = "http://remotebox.knobgoblin.org.uk/";
-    license = licenses.gpl2Plus;
-    longDescription = ''
-      VirtualBox is traditionally considered to be a virtualization solution
-      aimed at the desktop. While it is certainly possible to install
-      VirtualBox on a server, it offers few remote management features beyond
-      using the vboxmanage command line.
-      RemoteBox aims to fill this gap by providing a graphical VirtualBox
-      client which is able to manage a VirtualBox server installation.
-    '';
-    platforms = platforms.all;
-    mainProgram = "remotebox";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2a0713973f0e..6aa1256fde65 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2164,6 +2164,7 @@ mapAliases {
   redpanda = redpanda-client; # Added 2023-10-14
   redpanda-server = throw "'redpanda-server' has been removed because it was broken for a long time"; # Added 2024-06-10
   relibc = throw "relibc has been removed due to lack of maintenance"; # Added 2024-09-02
+  remotebox = throw "remotebox has been removed because it was unmaintained and broken for a long time"; # Added 2025-09-11
   replay-sorcery = throw "replay-sorcery has been removed as it is unmaintained upstream. Consider using gpu-screen-recorder or obs-studio instead."; # Added 2024-07-13
   restinio_0_6 = throw "restinio_0_6 has been removed from nixpkgs as it's not needed by downstream packages"; # Added 2024-07-04
   retroarchBare = retroarch-bare; # Added 2024-11-23
