From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gh: use standard buildPhase
Date: Wed, 21 Oct 2026 02:02:01 +0000
Message-ID: <576643.patch.8fb9a1f947d6@nixpkgs.nixlore.dev>
In-Reply-To: <576643@nixpkgs.nixlore.dev>
References: <576643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576643/commits/8fb9a1f947d695840510a02245cb78fa27454f33
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 72f7eace7ad9995ecae997fa317bc64d64862862)
---
 pkgs/by-name/gh/gh/package.nix | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index 789b2b0924c0..cba9d07751cb 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -19,7 +19,11 @@ buildGo127Module (finalAttrs: {
     owner = "cli";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-txjOmo46nwRxIutYR/lnFgYEWZpkbWC/ilrMAfTaFZc=";
+    hash = "sha256-9H1Y+e1V4n9hEHa6B/mrygThbfITN+JyG8DSzXJTfYU=";
+
+    postCheckout = ''
+      git -C "$out" log -1 --pretty=%ct > $out/SOURCE_DATE_EPOCH
+    '';
   };
 
   vendorHash = "sha256-hsG6wc7AfgPZhkWwO8Xzu4yR54Rp5+Z6yeTjwnI9S+o=";
@@ -29,14 +33,24 @@ buildGo127Module (finalAttrs: {
     makeWrapper
   ];
 
-  # N.B.: using the Makefile is intentional.
-  # We pass "nixpkgs" for build.Date to avoid `gh --version` reporting a very old date.
-  buildPhase = ''
-    runHook preBuild
-    make GO_LDFLAGS="-X github.com/cli/cli/v${lib.versions.major finalAttrs.version}/internal/build.Date=nixpkgs" GH_VERSION=${finalAttrs.version} bin/gh ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) "manpages"}
-    runHook postBuild
+  # N.B.: using make (via the generic buildPhase) is intentional.
+  buildPhase = null;
+
+  # The custom build script (script/build.go) invoked by make will pick up SOURCE_DATE_EPOCH.
+  # It is used as the build date given by gh --version.
+  postPatch = ''
+    export SOURCE_DATE_EPOCH=$(cat SOURCE_DATE_EPOCH)
   '';
 
+  makeFlags = [
+    "bin/gh"
+  ]
+  ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "manpages"
+  ];
+
+  env.GH_VERSION = finalAttrs.version;
+
   installPhase = ''
     runHook preInstall
     installBin bin/gh
