From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moreutils: Create sub-packages per executable
Date: Fri, 02 Jan 2026 16:33:35 +0000
Message-ID: <476282.patch.0c3abe874987@nixpkgs.nixlore.dev>
In-Reply-To: <476282@nixpkgs.nixlore.dev>
References: <476282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476282/commits/0c3abe874987bf25f5a8912b1281fb458e63e49d
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each sub-package contains a single executable and its manual page.
---
 pkgs/tools/misc/moreutils/default.nix | 31 ++++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/moreutils/default.nix b/pkgs/tools/misc/moreutils/default.nix
index 8ff9aa80d4ea..0390c7b77204 100644
--- a/pkgs/tools/misc/moreutils/default.nix
+++ b/pkgs/tools/misc/moreutils/default.nix
@@ -12,7 +12,25 @@
   cctools,
   gitUpdater,
 }:
-
+let
+  subPackages = [
+    "chronic"
+    "combine"
+    "errno"
+    "ifdata"
+    "ifne"
+    "isutf8"
+    "lckdo"
+    "mispipe"
+    "parallel"
+    "pee"
+    "sponge"
+    "ts"
+    "vidir"
+    "vipe"
+    "zrun"
+  ];
+in
 stdenv.mkDerivation rec {
   pname = "moreutils";
   version = "0.70";
@@ -23,6 +41,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-71ACHzzk258U4q2L7GJ59mrMZG99M7nQkcH4gHafGP0=";
   };
 
+  outputs = [
+    "out"
+  ]
+  ++ subPackages;
+
   strictDeps = true;
   nativeBuildInputs = [
     makeWrapper
@@ -50,6 +73,12 @@ stdenv.mkDerivation rec {
     "PREFIX=${placeholder "out"}"
   ];
 
+  postInstall = lib.strings.join "\n" (
+    lib.lists.map (
+      p: "moveToOutput bin/${p} \$${p} && moveToOutput share/man/man1/${p}.1 \$${p}"
+    ) subPackages
+  );
+
   passthru.updateScript = gitUpdater {
     # No nicer place to find latest release.
     url = "git://git.joeyh.name/moreutils";
