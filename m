From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeroclaw: fix build and test dependencies
Date: Sat, 21 Nov 2026 15:51:08 +0000
Message-ID: <591368.patch.c4cd2eaf7afb@nixpkgs.nixlore.dev>
In-Reply-To: <591368@nixpkgs.nixlore.dev>
References: <591368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591368/commits/c4cd2eaf7afbfdb2466f97253884460bb9909877
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.1 Sol low in Paseo/0.16.2
---
 pkgs/by-name/ze/zeroclaw/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
index bfe2ea3456f9..153f31ad7bc3 100644
--- a/pkgs/by-name/ze/zeroclaw/package.nix
+++ b/pkgs/by-name/ze/zeroclaw/package.nix
@@ -7,10 +7,14 @@
   nodejs,
   pkg-config,
   protobuf,
+  aws-lc,
   sqlite,
   writableTmpDirAsHomeHook,
   gitMinimal,
   jq,
+  python3,
+  expect,
+  curl,
   versionCheckHook,
   makeBinaryWrapper,
   which,
@@ -33,13 +37,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # zerocode is a separate workspace member and expects the daemon beside it.
   cargoBuildFlags = [
     "--package"
-    "zeroclawlabs"
+    "zeroclaw"
     "--package"
     "zerocode"
   ]
   ++ lib.optionals withMatrix [
     "--features"
-    "zeroclawlabs/channel-matrix"
+    "zeroclaw/channel-matrix"
   ];
   cargoTestFlags = finalAttrs.cargoBuildFlags;
 
@@ -70,6 +74,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     sqlite
   ];
 
@@ -80,11 +85,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     popd
   '';
 
+  preCheck = ''
+    unset RUST_LOG
+  '';
+
   # the release-workflow architecture tests shell out to scripts/release/*.sh
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
     gitMinimal
     jq
+    python3
+    expect
+    curl
     which
   ];
 
