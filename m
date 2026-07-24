From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] python3Packages.fsspec: control cache expiry clocks
Date: Fri, 24 Jul 2026 02:02:32 +0000
Message-ID: <545092.patch.a5de3ba5ae58@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/a5de3ba5ae586822858d4c10e0e0cc9edbf77f7e
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make cache-expiry fixtures advance a controlled clock instead of depending on elapsed wall time.

Assisted-by: Codex
---
 pkgs/development/python-modules/fsspec/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/fsspec/default.nix b/pkgs/development/python-modules/fsspec/default.nix
index 17c040b245a8..7b6ef3014dc8 100644
--- a/pkgs/development/python-modules/fsspec/default.nix
+++ b/pkgs/development/python-modules/fsspec/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   hatchling,
@@ -53,6 +54,14 @@ buildPythonPackage rec {
     hatch-vcs
   ];
 
+  # Exercise cache expiry without requiring intervening I/O to finish in 100 ms.
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/fsspec/filesystem_spec/commit/00e5ca53e28c36f2140272f59a56638c474c8e76.patch";
+      hash = "sha256-yzcvZ2Mo3ItxPi9aEyV1ohLyHQsd5VGkiGahPU1qKZM=";
+    })
+  ];
+
   optional-dependencies = {
     abfs = [ adlfs ];
     adl = [ adlfs ];
