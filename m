From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchmail{,_7}: drop
Date: Fri, 03 Oct 2025 20:52:46 +0000
Message-ID: <448333.patch.8ac0263ee394@nixpkgs.nixlore.dev>
In-Reply-To: <448333@nixpkgs.nixlore.dev>
References: <448333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448333/commits/8ac0263ee394605efd5b57391739d52f172c4ffe
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchmail_7` hasn't been updated since being added to the tree in 2022,
and `fetchmail` lost its only maintainer in 2021, with only automatic
updates via r-ryantm since. Due to new security vulnerabilities in the
package, with no one to maintain it, it's being dropped.
---
 doc/release-notes/rl-2511.section.md         |  2 +
 pkgs/applications/misc/fetchmail/default.nix | 40 ----------------
 pkgs/applications/misc/fetchmail/v7.nix      | 49 --------------------
 pkgs/top-level/aliases.nix                   |  2 +
 pkgs/top-level/all-packages.nix              |  3 --
 5 files changed, 4 insertions(+), 92 deletions(-)
 delete mode 100644 pkgs/applications/misc/fetchmail/default.nix
 delete mode 100644 pkgs/applications/misc/fetchmail/v7.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index c6195a3017c1..19ae8bec6c8c 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -74,6 +74,8 @@
 
 - `kbd` package's `outputs` now include a `man` and `scripts` outputs. The `unicode_start` and `unicode_stop` Bash scripts are now part of the `scripts` output, allowing most usages of the `kbd` package to not pull in `bash`.
 
+- `fetchmail` and `fetchmail_7` have been removed, since they did not have active maintainers in nixpkgs, and had security issues.
+
 - `spidermonkey_91` has been removed, as it has been EOL since September 2022.
 
 - `hiawata` has been removed, due to lack of active development upstream, lack of maintainership downstream and upcoming security issues.
diff --git a/pkgs/applications/misc/fetchmail/default.nix b/pkgs/applications/misc/fetchmail/default.nix
deleted file mode 100644
index d5f5f33f6b18..000000000000
--- a/pkgs/applications/misc/fetchmail/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  openssl,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fetchmail";
-  version = "6.5.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/fetchmail/fetchmail-${version}.tar.xz";
-    sha256 = "sha256-yj/blRQcJ3rKEJvnf01FtH4D7gEAQwWN2QvBgttRjUo=";
-  };
-
-  buildInputs = [
-    openssl
-    python3
-  ];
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
diff --git a/pkgs/applications/misc/fetchmail/v7.nix b/pkgs/applications/misc/fetchmail/v7.nix
deleted file mode 100644
index d9680b164b5d..000000000000
--- a/pkgs/applications/misc/fetchmail/v7.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  pkgs,
-}:
-
-stdenv.mkDerivation {
-  pname = "fetchmail";
-  version = "unstable-2022-05-26";
-
-  src = pkgs.fetchFromGitLab {
-    owner = "fetchmail";
-    repo = "fetchmail";
-    rev = "30b368fb8660d8fec08be1cdf2606c160b4bcb80";
-    hash = "sha256-83D2YlFCODK2YD+oLICdim2NtNkkJU67S3YLi8Q6ga8=";
-  };
-
-  buildInputs = with pkgs; [
-    openssl
-    python3
-  ];
-  nativeBuildInputs = with pkgs; [
-    autoreconfHook
-    pkg-config
-    bison
-    flex
-  ];
-
-  configureFlags = [ "--with-ssl=${pkgs.openssl.dev}" ];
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
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5b26bca0c40d..769e02ee2ef8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -888,6 +888,8 @@ mapAliases {
   ferdi = throw "'ferdi' has been removed, upstream does not exist anymore and the package is insecure"; # Added 2024-08-22
   fetchbower = throw "fetchbower has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17
   fetchFromGithub = throw "You meant fetchFromGitHub, with a capital H"; # preserve, reason: common typo
+  fetchmail = throw "'fetchmail' has been removed, as it was unmaintained in nixpkgs and had outstanding security issues"; # Added 2025-10-04
+  fetchmail_7 = throw "'fetchmail_7' has been removed, as it was unmaintained in nixpkgs"; # Added 2025-10-04
   ffmpeg_5 = throw "ffmpeg_5 has been removed, please use another version"; # Added 2024-07-12
   ffmpeg_5-headless = throw "ffmpeg_5-headless has been removed, please use another version"; # Added 2024-07-12
   ffmpeg_5-full = throw "ffmpeg_5-full has been removed, please use another version"; # Added 2024-07-12
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f8c5ebc24aa..1d469195992c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11266,9 +11266,6 @@ with pkgs;
         ];
       };
 
-  fetchmail = callPackage ../applications/misc/fetchmail { };
-  fetchmail_7 = callPackage ../applications/misc/fetchmail/v7.nix { };
-
   firewalld-gui = firewalld.override { withGui = true; };
 
   flacon = libsForQt5.callPackage ../applications/audio/flacon { };
