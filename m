From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rapidfuzz: support taskflow 4.1.0
Date: Sun, 21 Jun 2026 16:28:55 +0000
Message-ID: <533957.patch.270f11ec388e@nixpkgs.nixlore.dev>
In-Reply-To: <533957@nixpkgs.nixlore.dev>
References: <533957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533957/commits/270f11ec388e0c1c85203b06613b2e1c7f7c5a78
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rapidfuzz/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index 64d39f70ac98..70dd56e9c192 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   clang-tools,
   cmake,
   cython,
@@ -28,6 +29,15 @@ buildPythonPackage rec {
     hash = "sha256-wF7eeSD6GQfN0EOwDvrgjMqN5u2wxXFlktQS7nIKgkU=";
   };
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/rapidfuzz/RapidFuzz/pull/486
+      name = "support-taskflow-4.1.0.patch";
+      url = "https://github.com/rapidfuzz/RapidFuzz/commit/76fa54bf8c3f2d24879ca1966ea98bbba7b3c9d6.patch";
+      hash = "sha256-hJZtYNLSqK5NgcBAcvrf9NPh3Z0+pSlyy0W+uJ96kBQ=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "Cython >=3.1.6, <3.3.0" "Cython >=3.1.6"
