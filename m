From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] sniproxy: 0.7.0 -> 0.24.2, switch to the maintained fork
Date: Sat, 07 Nov 2026 17:48:41 +0000
Message-ID: <584605.patch.05e40c13e698@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/05e40c13e69818d1e259ee0b5cdfcfa0f85ead63
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has not released since 0.7.0, and that version is vulnerable to
CVE-2026-119760 (NixOS#581363).

renaudallard's fork has the fix and years of hardening (c-ares instead
of udns, seccomp, OpenSSL, DTLS, HTTP/2), so follow it from now on.

(cherry picked from commit 692c796ed203c1d53fa65569ed57593797c0bcf2)
---
 .../modules/services/networking/sniproxy.nix  |  2 +-
 pkgs/by-name/sn/sniproxy/gettext-0.25.patch   | 14 -------
 pkgs/by-name/sn/sniproxy/package.nix          | 38 ++++++++++++++-----
 3 files changed, 29 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/by-name/sn/sniproxy/gettext-0.25.patch

diff --git a/nixos/modules/services/networking/sniproxy.nix b/nixos/modules/services/networking/sniproxy.nix
index ec79a70d1efc..b4fd5f9d3343 100644
--- a/nixos/modules/services/networking/sniproxy.nix
+++ b/nixos/modules/services/networking/sniproxy.nix
@@ -73,7 +73,7 @@ in
 
       serviceConfig = {
         Type = "forking";
-        ExecStart = "${pkgs.sniproxy}/bin/sniproxy -c ${configFile}";
+        ExecStart = "${pkgs.sniproxy}/bin/sniproxy -i -c ${configFile}";
         LogsDirectory = "sniproxy";
         LogsDirectoryMode = "0640";
         Restart = "always";
diff --git a/pkgs/by-name/sn/sniproxy/gettext-0.25.patch b/pkgs/by-name/sn/sniproxy/gettext-0.25.patch
deleted file mode 100644
index 9ca8353ad854..000000000000
--- a/pkgs/by-name/sn/sniproxy/gettext-0.25.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index cac74f1..a6bc935 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -9,6 +9,9 @@ AM_INIT_AUTOMAKE([subdir-objects])
- AM_SILENT_RULES([yes])
- AC_GNU_SOURCE
- 
-+AM_GNU_GETTEXT_VERSION([0.25])
-+AM_GNU_GETTEXT([external])
-+
- # Checks for programs.
- AC_PROG_CC_C99
- # Required by automake < 1.14
diff --git a/pkgs/by-name/sn/sniproxy/package.nix b/pkgs/by-name/sn/sniproxy/package.nix
index 2c3c06e6ee19..669ed01c8049 100644
--- a/pkgs/by-name/sn/sniproxy/package.nix
+++ b/pkgs/by-name/sn/sniproxy/package.nix
@@ -3,39 +3,57 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  gettext,
+  c-ares,
+  curl,
+  libbsd,
   libev,
+  libseccomp,
+  openssl,
   pcre2,
+  perl,
   pkg-config,
-  udns,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sniproxy";
-  version = "0.7.0";
+  version = "0.24.2";
 
+  # Upstream dlundquist/sniproxy stopped releasing at 0.7.0.
+  # That version is vulnerable CVE-2026-119760.
+  # The fork is the maintained version. It contains additional hardening and
+  # better dependencies.
   src = fetchFromGitHub {
-    owner = "dlundquist";
+    owner = "renaudallard";
     repo = "sniproxy";
     tag = finalAttrs.version;
-    hash = "sha256-TUXwixnBFdegYRzeXlLVno2M3gVXyCw5Jdfb9ulOROs=";
+    hash = "sha256-dMvBfAlYo4c/xfAMJu5uyrneTzLCo0gyaLCSdsM3o24=";
   };
 
-  patches = [ ./gettext-0.25.patch ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
   buildInputs = [
-    gettext
+    c-ares
+    libbsd
     libev
+    libseccomp
+    openssl
     pcre2
-    udns
   ];
 
+  postPatch = ''
+    patchShebangs tests
+  '';
+
+  nativeCheckInputs = [
+    curl
+    perl
+  ];
+  doCheck = true;
+
   meta = {
-    homepage = "https://github.com/dlundquist/sniproxy";
+    homepage = "https://github.com/renaudallard/sniproxy";
     description = "Transparent TLS and HTTP layer 4 proxy with SNI support";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [
