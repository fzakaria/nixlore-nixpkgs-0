From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libssh2: 1.11.1 -> 1.11.1-unstable-2026-06-30
Date: Tue, 30 Jun 2026 14:23:52 +0000
Message-ID: <537075.patch.0a7001f10724@nixpkgs.nixlore.dev>
In-Reply-To: <537075@nixpkgs.nixlore.dev>
References: <537075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537075/commits/0a7001f107247fc4513072ef7d8ebaf500d1c59d
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applies the current state of the [upstream
repo](https://github.com/libssh2/libssh2) to get fixes for CVEs.

Co-authored-by: sempiternal-aurora <78790545+sempiternal-aurora@users.noreply.github.com>
---
 pkgs/by-name/li/libssh2/CVE-2026-7598.patch | 38 ---------------------
 pkgs/by-name/li/libssh2/package.nix         | 24 ++++++-------
 pkgs/top-level/all-packages.nix             | 20 ++++++++---
 3 files changed, 26 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/by-name/li/libssh2/CVE-2026-7598.patch

diff --git a/pkgs/by-name/li/libssh2/CVE-2026-7598.patch b/pkgs/by-name/li/libssh2/CVE-2026-7598.patch
deleted file mode 100644
index b35b0ed7b56d..000000000000
--- a/pkgs/by-name/li/libssh2/CVE-2026-7598.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-diff --git a/src/userauth.c b/src/userauth.c
-index f8e02651c4..43d9ab9b9d 100644
---- a/src/userauth.c
-+++ b/src/userauth.c
-@@ -80,6 +80,12 @@ static char *userauth_list(LIBSSH2_SESSION *session, const char *username,
-         memset(&session->userauth_list_packet_requirev_state, 0,
-                sizeof(session->userauth_list_packet_requirev_state));
- 
-+        if(username_len > UINT32_MAX - 27) {
-+            _libssh2_error(session, LIBSSH2_ERROR_PROTO,
-+                           "username_len out of bounds");
-+            return NULL;
-+        }
-+
-         session->userauth_list_data_len = username_len + 27;
- 
-         if(session->userauth_list_data) {
-@@ -316,6 +322,11 @@ userauth_password(LIBSSH2_SESSION *session,
-          * 40 = packet_type(1) + username_len(4) + service_len(4) +
-          * service(14)"ssh-connection" + method_len(4) + method(8)"password" +
-          * chgpwdbool(1) + password_len(4) */
-+        if(username_len > UINT32_MAX - 40) {
-+            return _libssh2_error(session, LIBSSH2_ERROR_PROTO,
-+                                  "username_len out of bounds");
-+        }
-+
-         session->userauth_pswd_data_len = username_len + 40;
- 
-         session->userauth_pswd_data0 =
-@@ -456,7 +467,7 @@ userauth_password(LIBSSH2_SESSION *session,
-                         }
- 
-                         /* basic data_len + newpw_len(4) */
--                        if(username_len + password_len + 44 <= UINT_MAX) {
-+                        if(username_len <= UINT32_MAX - password_len - 44) {
-                             session->userauth_pswd_data_len =
-                                 username_len + password_len + 44;
-                             s = session->userauth_pswd_data =
diff --git a/pkgs/by-name/li/libssh2/package.nix b/pkgs/by-name/li/libssh2/package.nix
index 71ed533d7a74..cd33e706d652 100644
--- a/pkgs/by-name/li/libssh2/package.nix
+++ b/pkgs/by-name/li/libssh2/package.nix
@@ -1,6 +1,8 @@
 {
   lib,
   stdenv,
+  autoconf,
+  automake,
   fetchurl,
   openssl,
   zlib,
@@ -16,24 +18,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libssh2";
-  version = "1.11.1";
+  version = "1.11.1-unstable-2026-06-30";
 
   src = fetchurl {
-    url = "https://www.libssh2.org/download/libssh2-${finalAttrs.version}.tar.gz";
-    hash = "sha256-2ex2y+NNuY7sNTn+LImdJrDIN8s+tGalaw8QnKv2WPc=";
+    url = "https://github.com/libssh2/libssh2/archive/6dc44da80e4ae2adfb188c1eefc5578c7bec0e67.tar.gz";
+    hash = "sha256-whgtUJ6oMcHh32+FGKQ29KhxfPJ+6L3R/Tasq+xacZE=";
+    name = finalAttrs.version;
   };
 
-  patches = [
-    # https://github.com/libssh2/libssh2/commit/256d04b60d80bf1190e96b0ad1e91b2174d744b1
-    ./CVE-2026-7598.patch
-  ];
-
-  # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
-  # necessary for FreeBSD code path in configure
-  postPatch = ''
-    substituteInPlace ./config.guess --replace-fail /usr/bin/uname uname
-  '';
-
   outputs = [
     "out"
     "dev"
@@ -42,6 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ openssl ]; # see Libs: in libssh2.pc
   buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isMinGW windows.mingw_w64;
+  nativeBuildInputs = [
+    autoconf
+    automake
+  ];
 
   passthru.tests = {
     inherit
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2de278fceb56..30ac89e684b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -597,10 +597,22 @@ with pkgs;
             };
             inherit perl;
           };
-          libssh2 = buildPackages.libssh2.override {
-            fetchurl = stdenv.fetchurlBoot;
-            inherit zlib openssl;
-          };
+          libssh2 =
+            let
+              fetchurl = stdenv.fetchurlBoot;
+              m4 = m4.override { inherit fetchurl; };
+              autoconf = autoconf.override { inherit fetchurl m4; };
+              automake = automake.override { inherit autoconf fetchurl; };
+            in
+            buildPackages.libssh2.override {
+              inherit
+                autoconf
+                automake
+                fetchurl
+                openssl
+                zlib
+                ;
+            };
           # On darwin, libkrb5 needs bootstrap_cmds which would require
           # converting many packages to fetchurl_boot to avoid evaluation cycles.
           # So turn gssSupport off there, and on Windows.
