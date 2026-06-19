From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] wip: fiduswriter: use granian; fix python path
Date: Fri, 19 Jun 2026 10:45:24 +0000
Message-ID: <533259.patch.38210617061b@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/38210617061bbe60fb9b2ab9d97659d9307983d1
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fiduswriter/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/fiduswriter/package.nix b/pkgs/by-name/fi/fiduswriter/package.nix
index cf224ec89da8..1719af5cbcb9 100644
--- a/pkgs/by-name/fi/fiduswriter/package.nix
+++ b/pkgs/by-name/fi/fiduswriter/package.nix
@@ -115,7 +115,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python fiduswriter/manage.py collectstatic
   '';
 
-  env.FIDUS_OUT_DIR = "${placeholder "out"}/${python3Packages.python.sitePackages}/fiduswriter";
+  env.FIDUS_OUT_DIR = "${placeholder "out"}/${python3Packages.python.sitePackages}";
 
   makeWrapperArgs = [
     "--prefix"
@@ -127,11 +127,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
   postFixup = ''
     mkdir -p $out/bin
 
-    makeWrapper ${lib.getExe python3Packages.gunicorn} $out/bin/gunicorn \
+    makeWrapper ${lib.getExe python3Packages.granian} $out/bin/granian \
       "''${makeWrapperArgs[@]}"
 
-    makeWrapper ${lib.getExe python3Packages.gunicorn} $out/bin/fiduswriter-start \
-      --add-flags '--bind ''${HOST_IP:-0.0.0.0}:''${HOST_PORT:-8000} fiduswriter.wsgi:application' \
+    makeWrapper ${lib.getExe python3Packages.granian} $out/bin/fiduswriter-start \
+      --add-flags '--host ''${GRANIAN_HOST:-0.0.0.0} --port ''${GRANIAN_PORT:-8000} fiduswriter.asgi:application' \
       "''${makeWrapperArgs[@]}"
   '';
 
