From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gforth: fix build
Date: Sun, 29 Nov 2026 14:07:21 +0000
Message-ID: <595047.patch.8d6a836a3599@nixpkgs.nixlore.dev>
In-Reply-To: <595047@nixpkgs.nixlore.dev>
References: <595047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595047/commits/8d6a836a3599d76ffbd74e14ae74cca8deacd378
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit ce894d68b24d95a81a5810b9f7baa4e7d5ce3576)
---
 pkgs/by-name/gf/gforth/swig.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gf/gforth/swig.nix b/pkgs/by-name/gf/gforth/swig.nix
index c13d24743f18..4d9baaa57847 100644
--- a/pkgs/by-name/gf/gforth/swig.nix
+++ b/pkgs/by-name/gf/gforth/swig.nix
@@ -1,6 +1,5 @@
 {
   swig,
-  pcre2,
   fetchFromGitHub,
 }:
 
@@ -16,9 +15,9 @@ swig.overrideAttrs (old: {
     sha256 = "sha256-ell63rIfnmFsUhyQl7OzP3kiVYUfPCDhrTFaw2KIEPQ=";
   };
 
-  configureFlags = old.configureFlags ++ [ "--with-forth=yes" ];
-
-  env.PCRE_CONFIG = "${pcre2.dev}/bin/pcre-config";
-
-  meta.broken = true; # stuck on legacy pcre
+  configureFlags = old.configureFlags ++ [
+    "--with-forth=yes"
+    # SWIG 3 needs the removed pcre (not pcre2); it is only used for regex %rename, which gforth doesn't use
+    "--without-pcre"
+  ];
 })
