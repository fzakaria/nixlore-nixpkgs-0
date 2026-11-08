From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minizign: 0.1.13 -> 0.1.14
Date: Sun, 08 Nov 2026 08:52:51 +0000
Message-ID: <584867.patch.cd4d8083a10b@nixpkgs.nixlore.dev>
In-Reply-To: <584867@nixpkgs.nixlore.dev>
References: <584867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584867/commits/cd4d8083a10bd7b19567d365e39ae7a724bfd3a1
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/mi/minizign/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mi/minizign/package.nix b/pkgs/by-name/mi/minizign/package.nix
index 18bb20faa1e3..c456ca2633f0 100644
--- a/pkgs/by-name/mi/minizign/package.nix
+++ b/pkgs/by-name/mi/minizign/package.nix
@@ -2,27 +2,28 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  zig_0_16,
+  zig_0_17,
+  versionCheckHook,
 }:
 
 let
-  zig = zig_0_16;
+  zig = zig_0_17;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "minizign";
-  version = "0.1.13";
+  version = "0.1.14";
 
   src = fetchFromGitHub {
     owner = "jedisct1";
     repo = "zig-minisign";
     tag = finalAttrs.version;
-    hash = "sha256-qGOGcpmmPPMN9Tm7k31aBXnbouPWXg69KjZLFLNPldo=";
+    hash = "sha256-th5jVLbGDfTJcciNevBZ+/w3Et3OW+puGHu9NexCsQs=";
   };
 
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) src pname version;
     fetchAll = true;
-    hash = "sha256-/ylcSBv+oPW+mcWO7ArPAR2rp1GGpmW0ajIlsQWcTJw=";
+    hash = "sha256-DxNZw68RIExGcWFmL6Q/ks67dSQQSdKo5P4U9sPZfZg=";
   };
 
   postConfigure = ''
@@ -33,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     zig
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Minisign reimplemented in Zig";
     homepage = "https://github.com/jedisct1/zig-minisign";
