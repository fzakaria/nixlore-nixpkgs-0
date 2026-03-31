From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vdrPlugins.femon: remove
Date: Tue, 31 Mar 2026 20:30:13 +0000
Message-ID: <505452.patch.5e579e1ba51b@nixpkgs.nixlore.dev>
In-Reply-To: <505452@nixpkgs.nixlore.dev>
References: <505452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505452/commits/5e579e1ba51b90f6478d8c76fec8b584ef846176
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/plugins.nix | 27 -------------------------
 1 file changed, 27 deletions(-)

diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
index 3b5cd138f729..752e90c49ed5 100644
--- a/pkgs/applications/video/vdr/plugins.nix
+++ b/pkgs/applications/video/vdr/plugins.nix
@@ -39,33 +39,6 @@ in
     buildInputs = oldAttr.buildInputs ++ [ ncurses ];
   });
 
-  femon = stdenv.mkDerivation rec {
-    pname = "vdr-femon";
-    version = "2.4.0";
-
-    buildInputs = [ vdr ];
-
-    src = fetchFromGitHub {
-      repo = "vdr-plugin-femon";
-      owner = "rofafor";
-      sha256 = "sha256-0qBMYgNKk7N9Bj8fAoOokUo+G9gfj16N5e7dhoKRBqs=";
-      rev = "v${version}";
-    };
-
-    postPatch = "substituteInPlace Makefile --replace /bin/true true";
-
-    makeFlags = [ "DESTDIR=$(out)" ];
-
-    meta = {
-      inherit (src.meta) homepage;
-      description = "DVB Frontend Status Monitor plugin for VDR";
-      maintainers = [ lib.maintainers.ck3d ];
-      license = lib.licenses.gpl2;
-      inherit (vdr.meta) platforms;
-    };
-
-  };
-
   vnsiserver = stdenv.mkDerivation rec {
     pname = "vdr-vnsiserver";
     version = "1.8.3";
