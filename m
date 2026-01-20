From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ntfy: remove XMPP support
Date: Tue, 20 Jan 2026 05:25:54 +0000
Message-ID: <481852.patch.e0bd71bb7c0c@nixpkgs.nixlore.dev>
In-Reply-To: <481852@nixpkgs.nixlore.dev>
References: <481852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481852/commits/e0bd71bb7c0c841bb24f896a6ba53e77ce5328dc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It didn't work anyway because sleekxmpp is broken.
---
 pkgs/by-name/nt/ntfy/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/nt/ntfy/package.nix b/pkgs/by-name/nt/ntfy/package.nix
index d21624f41393..0de848d58f96 100644
--- a/pkgs/by-name/nt/ntfy/package.nix
+++ b/pkgs/by-name/nt/ntfy/package.nix
@@ -4,7 +4,6 @@
   python3Packages,
   fetchFromGitHub,
   writableTmpDirAsHomeHook,
-  withXmpp ? false, # sleekxmpp doesn't support python 3.10, see https://github.com/dschep/ntfy/issues/266
   withMatrix ? true,
   withSlack ? true,
   withEmoji ? true,
@@ -42,10 +41,6 @@ python3Packages.buildPythonApplication rec {
         appdirs
         ntfy-webpush
       ]
-      ++ lib.optionals withXmpp [
-        sleekxmpp
-        dnspython
-      ]
       ++ lib.optionals withMatrix [
         matrix-client
       ]
@@ -72,12 +67,12 @@ python3Packages.buildPythonApplication rec {
   disabledTests = [
     # AssertionError: {'backends': ['default']} != {}
     "test_default_config"
-  ]
-  ++ lib.optionals (!withXmpp) [
+
+    # sleekxmpp was deprecated in favor of slixmpp
     "test_xmpp"
   ];
 
-  disabledTestPaths = lib.optionals (!withXmpp) [
+  disabledTestPaths = [
     "tests/test_xmpp.py"
   ];
 
