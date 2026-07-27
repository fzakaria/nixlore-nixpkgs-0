From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] coreboot-toolchain: backport patch to speed up cmake build
Date: Mon, 27 Jul 2026 04:29:48 +0000
Message-ID: <546168.patch.80c1cfc93efd@nixpkgs.nixlore.dev>
In-Reply-To: <546168@nixpkgs.nixlore.dev>
References: <546168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546168/commits/80c1cfc93efdb163f02913803fb3a5f98339dd8d
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in preparation for clang toolchain package
---
 .../tools/misc/coreboot-toolchain/default.nix          | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index 64359f53bd22..45b24459ce44 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -12,6 +12,7 @@ let
         callPackage,
         curl,
         fetchgit,
+        fetchpatch,
         flex,
         getopt,
         git,
@@ -40,6 +41,15 @@ let
           '';
         };
 
+        patches = [
+          (fetchpatch {
+            # Backport: util/crossgcc/buildgcc: bootstrap cmake with all threads
+            # https://review.coreboot.org/c/coreboot/+/94384
+            url = "https://review.coreboot.org/changes/coreboot~94384/revisions/2/patch?download&raw";
+            hash = "sha256-xAZwRA2hKVYGJmPw1MLa7IDPP962I5ZAAVXTaDqhfUg=";
+          })
+        ];
+
         archives = ./stable.nix;
 
         nativeBuildInputs = [
