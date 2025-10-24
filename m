From: "Hendrik Sokolowski" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owntone: 28.12 -> 29.0
Date: Fri, 24 Oct 2025 09:37:26 +0000
Message-ID: <455183.patch.5b681bb25b2b@nixpkgs.nixlore.dev>
In-Reply-To: <455183@nixpkgs.nixlore.dev>
References: <455183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455183/commits/5b681bb25b2b73fc354cb9deab36fc61069ad4dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86e6d056b681e45557825e3137831a495b57ed83)
---
 pkgs/by-name/ow/owntone/gettext-0.25.patch | 13 +++++++++++++
 pkgs/by-name/ow/owntone/package.nix        |  8 ++++++--
 2 files changed, 19 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ow/owntone/gettext-0.25.patch

diff --git a/pkgs/by-name/ow/owntone/gettext-0.25.patch b/pkgs/by-name/ow/owntone/gettext-0.25.patch
new file mode 100644
index 000000000000..7df3cbdd2204
--- /dev/null
+++ b/pkgs/by-name/ow/owntone/gettext-0.25.patch
@@ -0,0 +1,13 @@
+diff --git a/configure.ac b/configure.ac
+index 66d92954..05e81c52 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -10,6 +10,9 @@ AC_CONFIG_HEADERS([config.h])
+ AM_INIT_AUTOMAKE([foreign subdir-objects 1.11])
+ AM_SILENT_RULES([yes])
+
++AM_GNU_GETTEXT_VERSION([0.25])
++AM_GNU_GETTEXT([external])
++
+ dnl Requires autoconf 2.60
+ AC_USE_SYSTEM_EXTENSIONS
diff --git a/pkgs/by-name/ow/owntone/package.nix b/pkgs/by-name/ow/owntone/package.nix
index 7e755a54a027..49a4df588b4a 100644
--- a/pkgs/by-name/ow/owntone/package.nix
+++ b/pkgs/by-name/ow/owntone/package.nix
@@ -37,14 +37,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "28.12";
+  version = "29.0";
   pname = "owntone";
 
   src = fetchFromGitHub {
     owner = "owntone";
     repo = "owntone-server";
     tag = finalAttrs.version;
-    hash = "sha256-Mj3G1+Hwa/zl0AM4SO6TcB4W3WJkpIDzrSPEFx0vaEk=";
+    hash = "sha256-Z9u5clC6m5gDAKkvyvrQs9muNK/P0ipHgQUmTHLRumE=";
   };
 
   nativeBuildInputs = [
@@ -83,6 +83,10 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionals chromecastSupport [ "--enable-chromecast" ]
     ++ lib.optionals pulseSupport [ "--with-pulseaudio" ];
 
+  patches = [
+    ./gettext-0.25.patch
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
