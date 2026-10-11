From: "Spenser Truex" <truex@equwal.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msmtp: 1.8.32 -> 1.8.34
Date: Sun, 11 Oct 2026 02:58:05 +0000
Message-ID: <572671.patch.d77ace37f64d@nixpkgs.nixlore.dev>
In-Reply-To: <572671@nixpkgs.nixlore.dev>
References: <572671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572671/commits/d77ace37f64d4f2ab220d5d6396192863451bde0
X-GitHub-Login: equwal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msmtp/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ms/msmtp/package.nix b/pkgs/by-name/ms/msmtp/package.nix
index fd0cd9a9e1f5..b4f73814d327 100644
--- a/pkgs/by-name/ms/msmtp/package.nix
+++ b/pkgs/by-name/ms/msmtp/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   bash,
   coreutils,
+  curl,
   gnugrep,
   gnused,
   gnutls,
@@ -15,6 +16,7 @@
   libidn2,
   netcat-gnu,
   texinfo,
+  util-linux,
   which,
   withKeyring ? true,
   libsecret,
@@ -31,13 +33,13 @@
 let
   inherit (lib) getBin getExe optionals;
 
-  version = "1.8.32";
+  version = "1.8.34";
 
   src = fetchFromGitHub {
     owner = "marlam";
     repo = "msmtp";
     rev = "msmtp-${version}";
-    hash = "sha256-ofyDtP7KgTKX/O1O4g3OcDwgihDveAiJ5s5GQtSqf28=";
+    hash = "sha256-0gDCnpgdrGLM7TSODlkiNqqDwfUgfTH8BMH1Q4DKxdk=";
   };
 
   meta = {
@@ -120,15 +122,18 @@ let
         inputs = [
           binaries
           coreutils
+          curl
           gnugrep
           gnused
           netcat-gnu
+          util-linux
           which
         ]
         ++ optionals withSystemd [ systemd ]
         ++ optionals withLibnotify [ libnotify ];
         execer = [
           "cannot:${getBin binaries}/bin/msmtp"
+          "cannot:${getBin curl}/bin/curl"
           "cannot:${getBin netcat-gnu}/bin/nc"
         ]
         ++ optionals withSystemd [
@@ -143,7 +148,7 @@ let
         ]
         ++ optionals (!withSystemd) [ "systemd-cat" ]
         ++ optionals (!withLibnotify) [ "notify-send" ];
-        keep.source = [ "~/.msmtpqrc" ];
+        keep.source = [ "$XDG_CONFIG_HOME" "$MSMTPQ_RC" ];
       };
 
       msmtp-queue = {
