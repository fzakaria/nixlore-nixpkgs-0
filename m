From: "Tom Vincent" <git@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepseek-harness: 0.2.0-rc.2 -> 0.2.1-alpha.2
Date: Tue, 13 Oct 2026 13:21:56 +0000
Message-ID: <573598.patch.99aef7663503@nixpkgs.nixlore.dev>
In-Reply-To: <573598@nixpkgs.nixlore.dev>
References: <573598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573598/commits/99aef76635030cd96e44c1c5709547db96eab815
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deepseek-harness/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
index 1f4c3055ac97..17e05e985aed 100644
--- a/pkgs/by-name/de/deepseek-harness/package.nix
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "deepseek-harness";
-  version = "0.2.0-rc.2";
+  version = "0.2.1-alpha.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "deepseek-ai";
     repo = "deepseek-harness";
     tag = "dsh-v${finalAttrs.version}";
-    hash = "sha256-8r1HngwiAK6cjH5f70tBXsIx1wce2f3wp3VeYvq6/o0=";
+    hash = "sha256-jTbJYG/X2yl5Gc7UxWHX8jel0tPQF1EC01QPdWRXvOU=";
 
     # Capture the commit hash at fetch time to avoid git build dependency
     leaveDotGit = true;
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-+7jFaROKpN8XHFpulloK2lb0GsYXbEdMs/V7ZO9leKE=";
+    hash = "sha256-xj6Pw00JIpLHjRS7NROKTNY+GdExEKvHRyjJOwmyNXU=";
   };
 
   nativeBuildInputs = [
@@ -125,16 +125,22 @@ stdenv.mkDerivation (finalAttrs: {
           }
           ''
             export HOME=$TMPDIR
-            dsh --profile web --no-open >server.log 2>&1 &
+            dsh --profile web --no-open --port 0 >server.log 2>&1 &
             pid=$!
             trap 'kill $pid 2>/dev/null || true' EXIT
             for i in $(seq 1 30); do
-              if launch_url=$(grep -o 'http://127.0.0.1:3080/?token=[^[:space:]]*' server.log); then
+              if launch_url=$(grep -o 'http://127.0.0.1:[0-9]\+/?token=[^[:space:]]*' server.log); then
                 break
               fi
               sleep 1
             done
-            curl --fail --silent "''${launch_url:-}" | grep -q '<!doctype html>'
+            if [ -z "''${launch_url:-}" ]; then
+              echo "dsh web profile failed to print the authenticated launch URL" >&2
+              cat server.log >&2
+              exit 1
+            fi
+            echo "✓ Found launch URL on server logs ($launch_url)"
+            curl --fail --silent --show-error --location -c cookies.txt "$launch_url" | grep -q '<!doctype html>'
             touch $out
           '';
     };
