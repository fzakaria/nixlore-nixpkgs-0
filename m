From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xjump: drop
Date: Fri, 22 Aug 2025 05:41:27 +0000
Message-ID: <435780.patch.d5519a849c07@nixpkgs.nixlore.dev>
In-Reply-To: <435780@nixpkgs.nixlore.dev>
References: <435780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435780/commits/d5519a849c0794a1937feb181486df5039599c63
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version is considered a separate project, and the old version of the software should be deprecated and removed.
---
 pkgs/by-name/xj/xjump/darwin.patch | 21 ---------------
 pkgs/by-name/xj/xjump/package.nix  | 43 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 3 files changed, 1 insertion(+), 64 deletions(-)
 delete mode 100644 pkgs/by-name/xj/xjump/darwin.patch
 delete mode 100644 pkgs/by-name/xj/xjump/package.nix

diff --git a/pkgs/by-name/xj/xjump/darwin.patch b/pkgs/by-name/xj/xjump/darwin.patch
deleted file mode 100644
index 8221677658e3..000000000000
--- a/pkgs/by-name/xj/xjump/darwin.patch
+++ /dev/null
@@ -1,21 +0,0 @@
---- xjump/src/main.c	2018-02-20 09:15:15.608807657 +0100
-+++ xjump-patched/src/main.c	2018-02-20 09:15:34.148949100 +0100
-@@ -604,18 +604,6 @@
-    * optimistic privilege dropping function. */
-   setgroups(0, NULL);
- 
--  if (setresgid(-1, realgid, realgid) != 0) {
--    perror("Could not drop setgid privileges.  Aborting.");
--    exit(1);
--  }
--
--  /* Dropping user privileges must come last.
--   * Otherwise we won't be able to drop group privileges anymore */
--  if (setresuid(-1, realuid, realuid) != 0) {
--    perror("Could not drop setuid privileges.  Aborting.");
--    exit(1);
--  }
--
-   /* From now on we run with regular user privileges */
- 
-   static XtActionsRec a_table[] = {
diff --git a/pkgs/by-name/xj/xjump/package.nix b/pkgs/by-name/xj/xjump/package.nix
deleted file mode 100644
index aed50689aeda..000000000000
--- a/pkgs/by-name/xj/xjump/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  libX11,
-  libXt,
-  libXpm,
-  libXaw,
-  localStateDir ? null,
-}:
-
-stdenv.mkDerivation {
-  pname = "xjump";
-  version = "2.9.3";
-  src = fetchFromGitHub {
-    owner = "hugomg";
-    repo = "xjump";
-    rev = "e7f20fb8c2c456bed70abb046c1a966462192b80";
-    sha256 = "0hq4739cvi5a47pxdc0wwkj2lmlqbf1xigq0v85qs5bq3ixmq2f7";
-  };
-  nativeBuildInputs = [
-    autoconf
-    automake
-  ];
-  buildInputs = [
-    libX11
-    libXt
-    libXpm
-    libXaw
-  ];
-  preConfigure = "autoreconf --install";
-  patches = lib.optionals stdenv.buildPlatform.isDarwin [ ./darwin.patch ];
-  configureFlags = lib.optionals (localStateDir != null) [ "--localstatedir=${localStateDir}" ];
-
-  meta = with lib; {
-    description = "Falling tower game";
-    mainProgram = "xjump";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ pmeunier ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 56f14e523835..67604e714bd8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2385,6 +2385,7 @@ mapAliases {
   xenPackages = throw "The attributes in the xenPackages set have been promoted to the top-level. (xenPackages.xen_4_19 -> xen)";
   xineLib = throw "'xineLib' has been renamed to/replaced by 'xine-lib'"; # Converted to throw 2024-10-17
   xineUI = throw "'xineUI' has been renamed to/replaced by 'xine-ui'"; # Converted to throw 2024-10-17
+  xjump = throw "'xjump' has been removed as it is unmaintained"; # Added 2025-08-22
   xlsxgrep = throw "'xlsxgrep' has been dropped due to lack of maintenance."; # Added 2024-11-01
   xmlada = gnatPackages.xmlada; # Added 2024-02-25
   xmlroff = throw "'xmlroff' has been removed as it is unmaintained and broken"; # Added 2025-05-18
