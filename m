From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: use cacert bundle instead of vendored CA bundles
Date: Fri, 23 Oct 2026 11:38:53 +0000
Message-ID: <577805.patch.c7993316fbc4@nixpkgs.nixlore.dev>
In-Reply-To: <577805@nixpkgs.nixlore.dev>
References: <577805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577805/commits/c7993316fbc48e7fa951711fd29daf337544f222
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mo/moodle/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mo/moodle/package.nix b/pkgs/by-name/mo/moodle/package.nix
index 15ea3fc38f93..c26ab39b3a31 100644
--- a/pkgs/by-name/mo/moodle/package.nix
+++ b/pkgs/by-name/mo/moodle/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   writeText,
+  cacert,
   plugins ? [ ],
   nixosTests,
 }:
@@ -111,6 +112,11 @@ stdenv.mkDerivation rec {
     cp -r . $out/share/moodle
     cp ${phpConfig} $out/share/moodle/config.php
 
+    for f in public/lib/cacert.pem public/lib/google/src/Google/IO/cacerts.pem; do
+      rm $out/share/moodle/$f
+      ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/moodle/$f
+    done
+
     ${lib.concatStringsSep "\n" (
       map (
         p:
