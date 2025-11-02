From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fetchmail: move to pkgs/by-name
Date: Sun, 02 Nov 2025 03:01:41 +0000
Message-ID: <457696.patch.5ecffc520580@nixpkgs.nixlore.dev>
In-Reply-To: <457696@nixpkgs.nixlore.dev>
References: <457696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457696/commits/5ecffc5205805a20609d4cc7bd160c28446e8e1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fetchmail/default.nix | 43 --------------------
 pkgs/by-name/fe/fetchmail/package.nix        | 43 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  1 -
 3 files changed, 43 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/misc/fetchmail/default.nix
 create mode 100644 pkgs/by-name/fe/fetchmail/package.nix

diff --git a/pkgs/applications/misc/fetchmail/default.nix b/pkgs/applications/misc/fetchmail/default.nix
deleted file mode 100644
index ab61a26c5a32..000000000000
--- a/pkgs/applications/misc/fetchmail/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  openssl,
-  python3,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fetchmail";
-  version = "6.6.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/fetchmail/fetchmail-${version}.tar.xz";
-    hash = "sha256-e5wZ5mg+gn1VZ1GqXbXUS5Yeh76LMIdTW0kJuhtZMhw=";
-  };
-
-  buildInputs = [
-    openssl
-    python3
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  configureFlags = [ "--with-ssl=${openssl.dev}" ];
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
-    mainProgram = "fetchmail";
-  };
-}
diff --git a/pkgs/by-name/fe/fetchmail/package.nix b/pkgs/by-name/fe/fetchmail/package.nix
new file mode 100644
index 000000000000..ab61a26c5a32
--- /dev/null
+++ b/pkgs/by-name/fe/fetchmail/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  openssl,
+  python3,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fetchmail";
+  version = "6.6.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/fetchmail/fetchmail-${version}.tar.xz";
+    hash = "sha256-e5wZ5mg+gn1VZ1GqXbXUS5Yeh76LMIdTW0kJuhtZMhw=";
+  };
+
+  buildInputs = [
+    openssl
+    python3
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  configureFlags = [ "--with-ssl=${openssl.dev}" ];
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
+    mainProgram = "fetchmail";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27a3db1de03a..0495fd741b74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10951,7 +10951,6 @@ with pkgs;
         ];
       };
 
-  fetchmail = callPackage ../applications/misc/fetchmail { };
   fetchmail_7 = callPackage ../applications/misc/fetchmail/v7.nix { };
 
   firewalld-gui = firewalld.override { withGui = true; };
