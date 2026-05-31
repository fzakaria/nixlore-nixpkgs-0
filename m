From: "Hraban" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clisp: remove pcre
Date: Sun, 31 May 2026 22:50:52 +0000
Message-ID: <526532.patch.71d95e906225@nixpkgs.nixlore.dev>
In-Reply-To: <526532@nixpkgs.nixlore.dev>
References: <526532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526532/commits/71d95e906225fcc570124425b7cad42cca58647e
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/356387
---
 pkgs/development/interpreters/clisp/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/interpreters/clisp/default.nix b/pkgs/development/interpreters/clisp/default.nix
index 31282db8d289..08d4e5b357ec 100644
--- a/pkgs/development/interpreters/clisp/default.nix
+++ b/pkgs/development/interpreters/clisp/default.nix
@@ -14,7 +14,6 @@
   libsigsegv,
   gettext,
   ncurses,
-  pcre,
   zlib,
   readline,
   libffi,
@@ -32,7 +31,6 @@
   dllSupport ? true,
   withModules ? [
     "asdf"
-    "pcre"
     "rawsock"
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -80,7 +78,6 @@ stdenv.mkDerivation {
   ]
   ++ lib.optional (gettext != null) gettext
   ++ lib.optional (ncurses != null) ncurses
-  ++ lib.optional (pcre != null) pcre
   ++ lib.optional (zlib != null) zlib
   ++ lib.optional (readline != null) readline
   ++ lib.optional (ffcallAvailable && (libffi != null)) libffi
