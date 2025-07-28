From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-curl: fix build with gettext
Date: Mon, 28 Jul 2025 22:38:45 +0000
Message-ID: <429208.patch.9e3c9602a049@nixpkgs.nixlore.dev>
In-Reply-To: <429208@nixpkgs.nixlore.dev>
References: <429208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429208/commits/9e3c9602a0494101ea6de35fd873f49d7bf9a74b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gu/guile-curl/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gu/guile-curl/package.nix b/pkgs/by-name/gu/guile-curl/package.nix
index a990544b7600..740d88a2c8d4 100644
--- a/pkgs/by-name/gu/guile-curl/package.nix
+++ b/pkgs/by-name/gu/guile-curl/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  gettext,
   guile,
   pkg-config,
   texinfo,
@@ -34,6 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
     curl
   ];
 
+  # error: possibly undefined macro: AC_LIB_LINKFLAGS_FROM_LIBS
+  preAutoreconf = ''
+    cp ${gettext}/share/gettext/m4/lib-{ld,link,prefix}.m4 m4
+  '';
+
   meta = {
     description = "Bindings to cURL for GNU Guile";
     homepage = "https://github.com/spk121/guile-curl";
