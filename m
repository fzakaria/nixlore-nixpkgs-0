From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pacvim: fix unstable version scheme, modernize, adopt
Date: Sat, 03 Oct 2026 04:19:06 +0000
Message-ID: <569662.patch.38b5b0fe0055@nixpkgs.nixlore.dev>
In-Reply-To: <569662@nixpkgs.nixlore.dev>
References: <569662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569662/commits/38b5b0fe0055acf35740bf4d0a8a3a3c76b9dc1b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pacvim/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pa/pacvim/package.nix b/pkgs/by-name/pa/pacvim/package.nix
index cedf2bb48467..15b1b9cf7a2f 100644
--- a/pkgs/by-name/pa/pacvim/package.nix
+++ b/pkgs/by-name/pa/pacvim/package.nix
@@ -4,35 +4,46 @@
   fetchFromGitHub,
   fetchpatch,
   ncurses,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
   pname = "pacvim";
-  version = "2018-05-16";
+  version = "1.1.1-unstable-2018-05-16";
+
   src = fetchFromGitHub {
     owner = "jmoon018";
     repo = "PacVim";
     rev = "ca7c8833c22c5fe97974ba5247ef1fcc00cedb8e";
-    sha256 = "1kq6j7xmsl5qfl1246lyglkb2rs9mnb2rhsdrp18965dpbj2mhx2";
+    hash = "sha256-osMq5LqtmITCzU3DLJatSWexJn2eGiICdbhQXfuRBs8=";
   };
+
   patches = [
     # Fix pending upstream inclusion for ncurses-6.3 support:
     #   https://github.com/jmoon018/PacVim/pull/53
     (fetchpatch {
       name = "ncurses-6.3.patch";
       url = "https://github.com/jmoon018/PacVim/commit/760682824cdbb328af616ff43bf822ade23924f7.patch";
-      sha256 = "1y3928dc2nkfldqhpiqk0blbx7qj8ar35f1w7fb92qwxrj8p4i6g";
+      hash = "sha256-z0RykcydY5GWOzy4MrJCEp++6AITxwtxo25awRoSafg=";
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [ ncurses ];
+
   makeFlags = [ "PREFIX=$(out)" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
-    homepage = "https://github.com/jmoon018/PacVim";
     description = "Game that teaches you vim commands";
+    homepage = "https://github.com/jmoon018/PacVim";
     mainProgram = "pacvim";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
     license = lib.licenses.lgpl3;
     platforms = lib.platforms.unix;
   };
