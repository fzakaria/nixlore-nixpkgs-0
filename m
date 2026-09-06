From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: explicitly add libintl when nlsSupport is specified
Date: Sun, 06 Sep 2026 11:43:01 +0000
Message-ID: <560503.patch.b1302744a976@nixpkgs.nixlore.dev>
In-Reply-To: <560503@nixpkgs.nixlore.dev>
References: <560503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560503/commits/b1302744a976f11f71afc095ae023f715a1c454c
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index e4404ea00bb3..9a6b7a25d1c3 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -28,6 +28,7 @@
   makeWrapper,
   libiconv,
   libiconvReal,
+  libintl,
   pkgsHostHost,
   runtimeShellPackage,
   svnSupport ? false,
@@ -201,7 +202,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withLibsecret [
     glib
     libsecret
-  ];
+  ]
+  # git's ./configure disables NLS unless it finds libintl.h, which darwin's libc does not provide
+  ++ lib.optionals (nlsSupport && stdenv.hostPlatform.isDarwin) [ libintl ];
 
   # This is required for building the rust build.rs script when cross compiling
   depsBuildBuild = lib.optionals (rustSupport && (stdenv.buildPlatform != stdenv.hostPlatform)) [
