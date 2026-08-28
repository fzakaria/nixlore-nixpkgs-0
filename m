From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/82] termpaint: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:00 +0000
Message-ID: <557451.patch.52724515a3fd@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/52724515a3fd6a4c59ac4cd28698bcc67359292b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://hydra.nixos.org/build/344210222
---
 pkgs/by-name/te/termpaint/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/termpaint/package.nix b/pkgs/by-name/te/termpaint/package.nix
index b9cc6217119d..9656eb68d8e9 100644
--- a/pkgs/by-name/te/termpaint/package.nix
+++ b/pkgs/by-name/te/termpaint/package.nix
@@ -6,6 +6,7 @@
   ninja,
   pkg-config,
   python3,
+  fetchpatch,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "termpaint";
@@ -18,7 +19,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7mfGTC5vJ4806bDbrPMSVthtW05a+M3vgUlHGbtaI4Q=";
   };
 
-  patches = [ ./0001-meson.build-use-prefix.patch ];
+  patches = [
+    ./0001-meson.build-use-prefix.patch
+
+    # fix build w/ glibc-2.44
+    (fetchpatch {
+      url = "https://github.com/termpaint/termpaint/commit/6164fb5ff17fd3d05bf44e942539082aa71a2ff3.patch";
+      hash = "sha256-rTI0ZdJ6Q/a7M73igihd+4EZT9l6l+7oHGUnKmB5n0o=";
+    })
+  ];
 
   nativeBuildInputs = [
     meson
