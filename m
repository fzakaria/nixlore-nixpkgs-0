From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] optee-os: remove references to other nix outputs from optee binaries
Date: Fri, 25 Jul 2025 22:22:38 +0000
Message-ID: <428461.patch.c9aed15eaa7c@nixpkgs.nixlore.dev>
In-Reply-To: <428461@nixpkgs.nixlore.dev>
References: <428461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428461/commits/c9aed15eaa7cc6154d140f992e029af28aa0d749
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are standalone binaries that don't run on Linux, so any references
to other nix output paths are invalid and won't work, hence it is safe
to remove them.
---
 pkgs/misc/optee-os/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
index 2b3235e7445c..276afc909d53 100644
--- a/pkgs/misc/optee-os/default.nix
+++ b/pkgs/misc/optee-os/default.nix
@@ -2,6 +2,7 @@
   dtc,
   fetchFromGitHub,
   lib,
+  nukeReferences,
   pkgsBuildBuild,
   stdenv,
 }:
@@ -61,6 +62,7 @@ let
 
         nativeBuildInputs = [
           dtc
+          nukeReferences
           (pkgsBuildBuild.python3.withPackages (
             p: with p; [
               pyelftools
@@ -89,6 +91,8 @@ let
 
           mkdir -p $out
           cp out/core/{tee.elf,tee-pageable_v2.bin,tee.bin,tee-header_v2.bin,tee-pager_v2.bin,tee-raw.bin} $out
+          nuke-refs $out/*
+
           cp -r out/export-${taTarget} $devkit
 
           runHook postInstall
