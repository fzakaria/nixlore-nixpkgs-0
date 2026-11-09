From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mirth: add hello world test
Date: Mon, 09 Nov 2026 07:48:39 +0000
Message-ID: <585303.patch.4e3f38264231@nixpkgs.nixlore.dev>
In-Reply-To: <585303@nixpkgs.nixlore.dev>
References: <585303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585303/commits/4e3f38264231faad347371c3c5b2a772a7bb1840
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mirth/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
index bef10c65a9a3..665c95c642cd 100644
--- a/pkgs/by-name/mi/mirth/package.nix
+++ b/pkgs/by-name/mi/mirth/package.nix
@@ -4,6 +4,7 @@
   buildPackages,
   stdenv,
   makeBinaryWrapper,
+  runCommandCC,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -82,6 +83,28 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flags "-P $lib/lib/mirth"
   '';
 
+  passthru.tests = {
+    hello-world =
+      runCommandCC "${finalAttrs.pname}-hello-world"
+        {
+          src = finalAttrs.finalPackage.examples;
+          buildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          mirthc -o hello.c "$src/share/mirth/examples/hello.mth"
+          cc -o hello hello.c
+          if [ ! -x ./hello ]; then
+            echo "Did not make ./hello executable" >&2
+            exit 1
+          fi
+          if [ "$(./hello)" != "Hello, world!" ]; then
+            echo "Did not print “Hello, world!”" >&2
+            exit 1
+          fi
+          touch "$out"
+        '';
+  };
+
   meta = {
     description = "Concatenative functional programming language with strong static linear types";
     longDescription = ''
