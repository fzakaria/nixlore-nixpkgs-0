From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fetchmail_7: move to pkgs/by-name
Date: Sun, 02 Nov 2025 03:01:42 +0000
Message-ID: <457696.patch.27b3cce3f250@nixpkgs.nixlore.dev>
In-Reply-To: <457696@nixpkgs.nixlore.dev>
References: <457696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457696/commits/27b3cce3f2501df4499769154b9a6879ad415368
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fetchmail/v7.nix | 55 -------------------------
 pkgs/by-name/fe/fetchmail_7/package.nix | 55 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 55 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/applications/misc/fetchmail/v7.nix
 create mode 100644 pkgs/by-name/fe/fetchmail_7/package.nix

diff --git a/pkgs/applications/misc/fetchmail/v7.nix b/pkgs/applications/misc/fetchmail/v7.nix
deleted file mode 100644
index 5326aa73d380..000000000000
--- a/pkgs/applications/misc/fetchmail/v7.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  openssl,
-  python3,
-  autoreconfHook,
-  pkg-config,
-  bison,
-  flex,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fetchmail";
-  version = "7.0.0-alpha11";
-
-  src = fetchFromGitLab {
-    owner = "fetchmail";
-    repo = "fetchmail";
-    tag = finalAttrs.version;
-    hash = "sha256-83D2YlFCODK2YD+oLICdim2NtNkkJU67S3YLi8Q6ga8=";
-  };
-
-  buildInputs = [
-    openssl
-    python3
-  ];
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    bison
-    flex
-  ];
-
-  configureFlags = [ "--with-ssl=${openssl.dev}" ];
-
-  postInstall = ''
-    cp -a contrib/. $out/share/fetchmail-contrib
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.fetchmail.info/";
-    description = "Full-featured remote-mail retrieval and forwarding utility";
-    longDescription = ''
-      A full-featured, robust, well-documented remote-mail retrieval and
-      forwarding utility intended to be used over on-demand TCP/IP links
-      (such as SLIP or PPP connections). It supports every remote-mail
-      protocol now in use on the Internet: POP2, POP3, RPOP, APOP, KPOP,
-      all flavors of IMAP, ETRN, and ODMR. It can even support IPv6 and
-      IPSEC.
-    '';
-    platforms = platforms.unix;
-    license = licenses.gpl2Plus;
-  };
-})
diff --git a/pkgs/by-name/fe/fetchmail_7/package.nix b/pkgs/by-name/fe/fetchmail_7/package.nix
new file mode 100644
index 000000000000..5326aa73d380
--- /dev/null
+++ b/pkgs/by-name/fe/fetchmail_7/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  openssl,
+  python3,
+  autoreconfHook,
+  pkg-config,
+  bison,
+  flex,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fetchmail";
+  version = "7.0.0-alpha11";
+
+  src = fetchFromGitLab {
+    owner = "fetchmail";
+    repo = "fetchmail";
+    tag = finalAttrs.version;
+    hash = "sha256-83D2YlFCODK2YD+oLICdim2NtNkkJU67S3YLi8Q6ga8=";
+  };
+
+  buildInputs = [
+    openssl
+    python3
+  ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    bison
+    flex
+  ];
+
+  configureFlags = [ "--with-ssl=${openssl.dev}" ];
+
+  postInstall = ''
+    cp -a contrib/. $out/share/fetchmail-contrib
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.fetchmail.info/";
+    description = "Full-featured remote-mail retrieval and forwarding utility";
+    longDescription = ''
+      A full-featured, robust, well-documented remote-mail retrieval and
+      forwarding utility intended to be used over on-demand TCP/IP links
+      (such as SLIP or PPP connections). It supports every remote-mail
+      protocol now in use on the Internet: POP2, POP3, RPOP, APOP, KPOP,
+      all flavors of IMAP, ETRN, and ODMR. It can even support IPv6 and
+      IPSEC.
+    '';
+    platforms = platforms.unix;
+    license = licenses.gpl2Plus;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0495fd741b74..0130772f5741 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10951,8 +10951,6 @@ with pkgs;
         ];
       };
 
-  fetchmail_7 = callPackage ../applications/misc/fetchmail/v7.nix { };
-
   firewalld-gui = firewalld.override { withGui = true; };
 
   fldigi = callPackage ../applications/radio/fldigi {
