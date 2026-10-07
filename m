From: "mads256h" <mail@madsmogensen.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ps3netsrv: 20220813 -> 20260913
Date: Wed, 07 Oct 2026 12:42:50 +0000
Message-ID: <571306.patch.db14532e1bab@nixpkgs.nixlore.dev>
In-Reply-To: <571306@nixpkgs.nixlore.dev>
References: <571306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571306/commits/db14532e1bab3ea053dd2d1d43399b807aa7e305
X-GitHub-Login: mads256h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps3netsrv/package.nix | 31 ++++++++++++++++-----------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ps/ps3netsrv/package.nix b/pkgs/by-name/ps/ps3netsrv/package.nix
index 7c12ded94862..23d210f9b403 100644
--- a/pkgs/by-name/ps/ps3netsrv/package.nix
+++ b/pkgs/by-name/ps/ps3netsrv/package.nix
@@ -1,40 +1,47 @@
 {
   lib,
   stdenv,
-  fetchzip,
+  fetchFromGitHub,
   mbedtls,
   meson,
   ninja,
 }:
-let
-  webManModVersion = "1.47.42";
-in
 stdenv.mkDerivation rec {
   pname = "ps3netsrv";
-  version = "20220813";
+  version = "20260913";
 
-  src = fetchzip {
-    url = "https://github.com/aldostools/webMAN-MOD/releases/download/${webManModVersion}/${pname}_${version}.zip";
-    hash = "sha256-ynFuCD+tp8E/DDdB/HU9BCmwKcmQy6NBx26MKnP4W0o=";
+  src = fetchFromGitHub {
+    owner = "aldostools";
+    repo = pname;
+    tag = version;
+    hash = "sha256-Lsazt178L6oP9AzpKs4MP6aMRFq7HydJ/uVZMYbOWGE=";
   };
 
-  sourceRoot = "${src.name}/${pname}";
+  __structuredAttrs = true;
+  strictDeps = true;
 
-  buildInputs = [
+  # ps3netsrv will crash with a buffer overflow error,
+  # when trying loading a game without this.
+  hardeningDisable = [ "fortify" ];
+
+  nativeBuildInputs = [
     meson
     ninja
+  ];
+
+  buildInputs = [
     mbedtls
   ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Doff64_t=off_t";
 
   postInstall = ''
-    install -Dm644 ../LICENSE.TXT $out/usr/share/licenses/${pname}/LICENSE.TXT
+    install -Dm644 $src/LICENSE.TXT $out/usr/share/licenses/${pname}/LICENSE.TXT
   '';
 
   meta = {
     description = "PS3 Net Server (mod by aldostools)";
-    homepage = "https://github.com/aldostools/webMAN-MOD/";
+    homepage = "https://github.com/aldostools/ps3netsrv/";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ makefu ];
