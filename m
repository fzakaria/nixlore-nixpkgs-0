From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-socket: fix build with new uv-build
Date: Thu, 29 Oct 2026 11:00:54 +0000
Message-ID: <580466.patch.9f834be56c39@nixpkgs.nixlore.dev>
In-Reply-To: <580466@nixpkgs.nixlore.dev>
References: <580466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580466/commits/9f834be56c39056dfd69b1278372b050f2bc6b8c
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-socket/default.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-socket/default.nix b/pkgs/development/python-modules/pytest-socket/default.nix
index fe727aaecadf..ab7f937c1f09 100644
--- a/pkgs/development/python-modules/pytest-socket/default.nix
+++ b/pkgs/development/python-modules/pytest-socket/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   uv-build,
   pytest,
 }:
@@ -18,6 +19,15 @@ buildPythonPackage rec {
     hash = "sha256-Z8aCucbYR6kIgrtZlITPjElwBiIW7DhAk5oTnuiEwWQ=";
   };
 
+  patches = [
+    # allow uv-build 0.13
+    (fetchpatch {
+      url = "https://github.com/miketheman/pytest-socket/commit/e3ed717f36fe4794adc50712873e7c33fd43a581.patch";
+      hash = "sha256-MVuXAUscU/e4FdASdITN6HH2yTacBingUrfi2vvO1yQ=";
+      excludes = [ ".github/workflows/codspeed.yml" ];
+    })
+  ];
+
   nativeBuildInputs = [ uv-build ];
 
   buildInputs = [ pytest ];
