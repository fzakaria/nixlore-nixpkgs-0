From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rocksdict: disable testing on Darwin due to segfault
Date: Mon, 26 Jan 2026 22:47:19 +0000
Message-ID: <484194.patch.10e7ac2bdf05@nixpkgs.nixlore.dev>
In-Reply-To: <484194@nixpkgs.nixlore.dev>
References: <484194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484194/commits/10e7ac2bdf056b57342212ba0de6c0095c08384b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rocksdict/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/rocksdict/default.nix b/pkgs/development/python-modules/rocksdict/default.nix
index 01152c1c85ec..e235785e3b85 100644
--- a/pkgs/development/python-modules/rocksdict/default.nix
+++ b/pkgs/development/python-modules/rocksdict/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   rustPlatform,
@@ -57,6 +58,9 @@ buildPythonPackage (finalAttrs: {
     "test"
   ];
 
+  # Trace/BPT Trap 5 calling `pytest` on darwin.
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   meta = {
     description = "Python fast on-disk dictionary / RocksDB & SpeeDB Python binding";
     homepage = "https://github.com/rocksdict/RocksDict";
