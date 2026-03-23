From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.conda-libmamba-solver: fix build
Date: Mon, 23 Mar 2026 06:04:33 +0000
Message-ID: <502423.patch.270c8ea3af6e@nixpkgs.nixlore.dev>
In-Reply-To: <502423@nixpkgs.nixlore.dev>
References: <502423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502423/commits/270c8ea3af6e540ea94d3dfea2d68086f53d809a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/conda-libmamba-solver/default.nix        | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/conda-libmamba-solver/default.nix b/pkgs/development/python-modules/conda-libmamba-solver/default.nix
index 636b5d08bffb..7220bb94f1aa 100644
--- a/pkgs/development/python-modules/conda-libmamba-solver/default.nix
+++ b/pkgs/development/python-modules/conda-libmamba-solver/default.nix
@@ -6,6 +6,9 @@
   hatch-vcs,
   boltons,
   libmambapy,
+  msgpack,
+  requests,
+  zstandard,
 }:
 buildPythonPackage rec {
   pname = "conda-libmamba-solver";
@@ -28,6 +31,9 @@ buildPythonPackage rec {
   dependencies = [
     boltons
     libmambapy
+    msgpack
+    requests
+    zstandard
   ];
 
   # this package depends on conda for the import to run successfully, but conda depends on this package to execute.
