From: "Jake Leahy" <jake@leahy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim-atlas: 0.14.12 -> 0.16.3
Date: Sun, 04 Oct 2026 04:21:28 +0000
Message-ID: <570054.patch.49804fc01bbb@nixpkgs.nixlore.dev>
In-Reply-To: <570054@nixpkgs.nixlore.dev>
References: <570054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570054/commits/49804fc01bbbeb7001df63f446923cba1c8eee74
X-GitHub-Login: ire4ever1190
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add passthru.updateScript so the package can be updated automatically.
---
 pkgs/by-name/ni/nim-atlas/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nim-atlas/package.nix b/pkgs/by-name/ni/nim-atlas/package.nix
index 45fc0714523a..590c103265a9 100644
--- a/pkgs/by-name/ni/nim-atlas/package.nix
+++ b/pkgs/by-name/ni/nim-atlas/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNimPackage,
   fetchFromGitHub,
+  nix-update-script,
   openssl,
 }:
 
@@ -20,12 +21,12 @@ in
 buildNimPackage (
   final: prev: rec {
     pname = "atlas";
-    version = "0.14.12";
+    version = "0.16.3";
     src = fetchFromGitHub {
       owner = "nim-lang";
       repo = "atlas";
       rev = "${version}";
-      hash = "sha256-7LPjxqsWlZ0tjsXfMF0q93O9VLDgT+7J20QrJ+1ihDg=";
+      hash = "sha256-Lsb/m1r9NIy44OtdfDvEjPVLjfkXg0/9AUbnOPbXyPM=";
     };
     buildInputs = [ openssl ];
     preConfigure = ''
@@ -33,6 +34,7 @@ buildNimPackage (
       cp -r ${sat} deps/sat
     '';
     doCheck = false; # tests will clone repos
+    passthru.updateScript = nix-update-script { };
     meta = final.src.meta // {
       description = "Nim package cloner";
       mainProgram = "atlas";
