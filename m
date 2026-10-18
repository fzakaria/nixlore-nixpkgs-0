From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart: drop ripgrep build input
Date: Sun, 18 Oct 2026 07:03:13 +0000
Message-ID: <575510.patch.e15fa0e960bf@nixpkgs.nixlore.dev>
In-Reply-To: <575510@nixpkgs.nixlore.dev>
References: <575510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575510/commits/e15fa0e960bf1a51e47c1533419688fadbee9b1e
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/source/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
index 2345180b7590..60befe01d2e6 100644
--- a/pkgs/development/compilers/dart/source/default.nix
+++ b/pkgs/development/compilers/dart/source/default.nix
@@ -16,7 +16,6 @@
   pax-utils,
   pkg-config,
   python3,
-  ripgrep,
   stdenv,
   writableTmpDirAsHomeHook,
   writeShellScript,
@@ -127,7 +126,6 @@ dart-bin.overrideAttrs (oldAttrs: {
     gitMinimal
     gitSetupHook
     python3
-    ripgrep
     pkg-config
   ];
 
@@ -180,11 +178,11 @@ dart-bin.overrideAttrs (oldAttrs: {
     python3 tools/generate_sdk_version_file.py
     echo "" > tools/bots/dartdoc_footer.html
     JOBS_COUNT=''${NIX_BUILD_CORES:-2}
-    rg --no-ignore -l 'google-analytics\.com' . \
-      | rg -v "\.map\$" \
+    grep --recursive --files-with-matches --binary-files=without-match 'google-analytics\.com' . \
+      | grep --invert-match '\.map$' \
       | xargs --no-run-if-empty -t -n 1 -P "$JOBS_COUNT" \
         sed --in-place --regexp-extended 's|([^/]+\.)?google-analytics\.com|0\.0\.0\.0|g'
-    rg --no-ignore -l 'UA-[0-9]+-[0-9]+' . \
+    grep --recursive --files-with-matches --binary-files=without-match --extended-regexp 'UA-[0-9]+-[0-9]+' . \
       | xargs --no-run-if-empty -t -n 1 -P "$JOBS_COUNT" \
         sed --in-place --regexp-extended 's|UA-[0-9]+-[0-9]+|UA-2137-0|g'
   ''
