From: "Venkat-Sundaraneedi" <venkat.subrahmanyam.34@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usage: 5.1.0 -> 6.4.1
Date: Wed, 26 Aug 2026 05:52:17 +0000
Message-ID: <556626.patch.3c611ebacec0@nixpkgs.nixlore.dev>
In-Reply-To: <556626@nixpkgs.nixlore.dev>
References: <556626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556626/commits/3c611ebacec08abd894297c255b05a045bebc67b
X-GitHub-Login: 0xgsvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jdx/usage/compare/v5.1.0...v6.4.1

Changelog: https://github.com/jdx/usage/releases/tag/v6.4.1
---
 pkgs/by-name/us/usage/package.nix | 29 +++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/us/usage/package.nix b/pkgs/by-name/us/usage/package.nix
index 1590a88a66f6..f0ebbb7fb77f 100644
--- a/pkgs/by-name/us/usage/package.nix
+++ b/pkgs/by-name/us/usage/package.nix
@@ -13,16 +13,26 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "usage";
-  version = "5.1.0";
+  version = "6.4.1";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "usage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UbZ1KCTgFTwzZWxxwaQcoR1B7uHdP0OxJUKBvanIvbQ=";
+    hash = "sha256-6m2nD4f6dcRRbWCt3YB3hxh8khC7tQuvFTdAS8/wHxs=";
   };
 
-  cargoHash = "sha256-4NZdBvURBpfaaPAjtCmpDV99OE4/6HTZf5mmHcQ5NNU=";
+  cargoHash = "sha256-4Zu1lPRYO53kCLGuLN69XlGUpRH4o88ccaiU6A40DiY=";
+
+  # Upstream's releases ship only the `usage` binary.
+  cargoBuildFlags = [
+    "-p"
+    "usage-cli"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "usage-cli"
+  ];
 
   postPatch = ''
     substituteInPlace ./examples/*.sh \
@@ -37,15 +47,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     bashInteractive
   ];
 
-  # The bash completion tests drive `complete -D`, a builtin that bash only
-  # compiles in when readline support is enabled. The plain `bash` used in the
-  # build sandbox is built with `--disable-readline`, so the tests honor the
-  # USAGE_SHELL_BASH env var to run under a readline-enabled bash instead.
-  preCheck = ''
-    export USAGE_SHELL_BASH="${bashInteractive}/bin/bash"
-  '';
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+  postInstall = ''
+    installManPage ./cli/assets/usage.1
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd usage \
       --bash <($out/bin/usage --completions bash) \
       --fish <($out/bin/usage --completions fish) \
