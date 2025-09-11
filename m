From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_062/100]_editline:_1.17.1_=E2=86=92_1.17.1-unstable-2025?= =?utf-8?q?-05-24?=
Date: Thu, 11 Sep 2025 16:39:00 +0000
Message-ID: <442086.patch.483c3c834b8d@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/483c3c834b8d7d569f95821b8a36ae0778948886
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/editline/package.nix | 33 +++-------------------------
 1 file changed, 3 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ed/editline/package.nix b/pkgs/by-name/ed/editline/package.nix
index 7df7fe83936e..5942578b4896 100644
--- a/pkgs/by-name/ed/editline/package.nix
+++ b/pkgs/by-name/ed/editline/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   autoreconfHook,
   nix-update-script,
-  fetchpatch,
   ncurses ? null,
 
   # Enable `termcap` (`ncurses`) support.
@@ -17,40 +16,14 @@ assert lib.assertMsg (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "editline";
-  version = "1.17.1";
+  version = "1.17.1-unstable-2025-05-24";
   src = fetchFromGitHub {
     owner = "troglobit";
     repo = "editline";
-    rev = finalAttrs.version;
-    sha256 = "sha256-0FeDUVCUahbweH24nfaZwa7j7lSfZh1TnQK7KYqO+3g=";
+    rev = "f735e4d1d566cac3caa4a5e248179d07f0babefd";
+    sha256 = "sha256-MUXxSmhpQd8CZdGGC6Ln9eci85E+GBhlNk28VHUvjaU=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-for-home-end-in-tmux.patch";
-      url = "https://github.com/troglobit/editline/commit/265c1fb6a0b99bedb157dc7c320f2c9629136518.patch";
-      sha256 = "sha256-9fhQH0hT8BcykGzOUoT18HBtWjjoXnePSGDJQp8GH30=";
-    })
-
-    # Pending autoconf-2.72 upstream support:
-    #   https://github.com/troglobit/editline/pull/64
-    (fetchpatch {
-      name = "autoconf-2.72.patch";
-      url = "https://github.com/troglobit/editline/commit/f444a316f5178b8e20fe31e7b2d979e651da077e.patch";
-      hash = "sha256-m3jExTkPvE+ZBwHzf/A+ugzzfbLmeWYn726l7Po7f10=";
-    })
-
-    # Recognize `Alt-Left` and `Alt-Right` for navigating by words in more
-    # terminals/shells/platforms.
-    #
-    # See: https://github.com/troglobit/editline/pull/70
-    (fetchpatch {
-      name = "alt-left-alt-right-word-navigation.patch";
-      url = "https://github.com/troglobit/editline/commit/fb4d7268de024ed31ad2417f533cc0cbc2cd9b29.diff";
-      hash = "sha256-5zMsmpU5zFoffRUwFhI/vP57pEhGotcMPgn9AfI1SNg=";
-    })
-  ];
-
   configureFlags = [
     # Enable SIGSTOP (Ctrl-Z) behavior.
     (lib.enableFeature true "sigstop")
