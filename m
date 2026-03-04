From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kcgi: 0.10.8 -> 1.0.1
Date: Wed, 04 Mar 2026 09:04:19 +0000
Message-ID: <496521.patch.94059ed84a2d@nixpkgs.nixlore.dev>
In-Reply-To: <496521@nixpkgs.nixlore.dev>
References: <496521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496521/commits/94059ed84a2d0a8ee8eba7e9aeba764a11a84527
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcgi/package.nix | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/kc/kcgi/package.nix b/pkgs/by-name/kc/kcgi/package.nix
index bc3e11117cfc..d97fa7794d94 100644
--- a/pkgs/by-name/kc/kcgi/package.nix
+++ b/pkgs/by-name/kc/kcgi/package.nix
@@ -3,38 +3,46 @@
   stdenv,
   pkg-config,
   fetchFromGitHub,
+  bmake,
+  zlib,
   libbsd,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "kcgi";
-  version = "0.10.8";
-  underscoreVersion = lib.replaceStrings [ "." ] [ "_" ] version;
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "kristapsdz";
     repo = "kcgi";
-    rev = "VERSION_${underscoreVersion}";
-    sha256 = "0ha6r7bcgf6pcn5gbd2sl7835givhda1jql49c232f1iair1yqyp";
+    tag = "VERSION_${lib.replaceString "." "_" finalAttrs.version}";
+    hash = "sha256-XFcag1oRsw+Qu9tjJvRcg2gAg0E0wh3poI/2mksSok4=";
   };
+
   patchPhase = ''
     substituteInPlace configure \
-      --replace /usr/local /
+      --replace-fail PREFIX=\"/usr/local\" PREFIX=
   '';
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ ] ++ lib.optionals stdenv.hostPlatform.isLinux [ libbsd ];
+  nativeBuildInputs = [
+    pkg-config
+    bmake
+  ];
+  buildInputs = [ zlib ] ++ lib.optionals stdenv.hostPlatform.isLinux [ libbsd ];
 
   dontAddPrefix = true;
 
   installFlags = [ "DESTDIR=$(out)" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
     homepage = "https://kristaps.bsd.lv/kcgi";
+    changelog = "https://kristaps.bsd.lv/kcgi/archive.html";
     description = "Minimal CGI and FastCGI library for C/C++";
     license = lib.licenses.isc;
     platforms = lib.platforms.all;
     mainProgram = "kfcgi";
   };
-}
+})
