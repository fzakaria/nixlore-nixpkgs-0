From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adlplug: add updateScript and follow versioning guidelines
Date: Fri, 30 Jan 2026 08:46:45 +0000
Message-ID: <485256.patch.c5b1417de97a@nixpkgs.nixlore.dev>
In-Reply-To: <485256@nixpkgs.nixlore.dev>
References: <485256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485256/commits/c5b1417de97a9e82ec4ea45d7c98bde3bf767b01
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adlplug/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adlplug/package.nix b/pkgs/by-name/ad/adlplug/package.nix
index 32b532513fba..1eadcfd29e26 100644
--- a/pkgs/by-name/ad/adlplug/package.nix
+++ b/pkgs/by-name/ad/adlplug/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  unstableGitUpdater,
   cmake,
   pkg-config,
   fmt,
@@ -36,7 +37,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "${lib.strings.toLower type}plug";
-  version = "unstable-2021-12-17";
+  version = "1.0.2-unstable-2021-12-17";
 
   src = fetchFromGitHub {
     owner = "jpcima";
@@ -112,6 +113,11 @@ stdenv.mkDerivation {
     mv au/${mainProgram}.component $out/Library/Audio/Plug-Ins/Components/
   '';
 
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+    tagFormat = "v*";
+  };
+
   meta = {
     inherit mainProgram;
     description = "${chip} FM Chip Synthesizer";
