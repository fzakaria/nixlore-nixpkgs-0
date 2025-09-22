From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] deno: keep denort in a separate output
Date: Mon, 22 Sep 2025 14:18:01 +0000
Message-ID: <445232.patch.a7eb045fcc25@nixpkgs.nixlore.dev>
In-Reply-To: <445232@nixpkgs.nixlore.dev>
References: <445232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445232/commits/a7eb045fcc25a06705c51a7240503539dd6e896a
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously `denort` was built but removed from the final output.
Now it's available in a separate `rt` output to avoid bloating the main `out`
but also prevent rebuilding `deno` just for `denort`.
---
 pkgs/by-name/de/deno/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index e3375e595437..fb6add7ab6dc 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -30,6 +30,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deno";
   version = "2.5.1";
 
+  outputs = [
+    "out"
+    # holds denort, used for standalone binaries produced with deno
+    # https://github.com/denoland/deno/blob/45d333a1c331926d7df80f63c533293be03b0070/cli/standalone/binary.rs#L1206
+    "rt"
+  ];
+
   src = fetchFromGitHub {
     owner = "denoland";
     repo = "deno";
@@ -211,7 +218,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postInstall = ''
-    # Remove non-essential binaries like denort and test_server
+    mkdir -p "$rt/bin"
+    mv "$out/bin/denort" "$rt/bin/"
+    # Remove non-essential binaries like test_server
     find $out/bin/* -not -name "deno" -delete
   ''
   + lib.optionalString canExecute ''
