From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] mythtv: drop withWebKit toggle
Date: Sun, 26 Apr 2026 19:19:39 +0000
Message-ID: <513769.patch.99b73698a77b@nixpkgs.nixlore.dev>
In-Reply-To: <513769@nixpkgs.nixlore.dev>
References: <513769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513769/commits/99b73698a77b1cc1754cc4c451876a2fdf78485b
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mythtv/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/video/mythtv/default.nix b/pkgs/applications/video/mythtv/default.nix
index 483bf8df6d3b..b22bfb64ba47 100644
--- a/pkgs/applications/video/mythtv/default.nix
+++ b/pkgs/applications/video/mythtv/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   which,
   qtbase,
-  qtwebkit,
   qtscript,
   libpulseaudio,
   fftwSinglePrec,
@@ -39,7 +38,6 @@
   soundtouch,
   libzip,
   libhdhomerun,
-  withWebKit ? false,
 }:
 
 stdenv.mkDerivation rec {
@@ -89,8 +87,7 @@ stdenv.mkDerivation rec {
     soundtouch
     libzip
     libhdhomerun
-  ]
-  ++ lib.optional withWebKit qtwebkit;
+  ];
   nativeBuildInputs = [
     pkg-config
     which
