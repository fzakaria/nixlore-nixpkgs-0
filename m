From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymupdf4llm: 0.0.27 -> 0.2.7
Date: Sat, 03 Jan 2026 13:37:16 +0000
Message-ID: <476597.patch.af5689bafd61@nixpkgs.nixlore.dev>
In-Reply-To: <476597@nixpkgs.nixlore.dev>
References: <476597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476597/commits/af5689bafd613a1efe15460996b5946a627cc10d
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymupdf4llm/default.nix    | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pymupdf4llm/default.nix b/pkgs/development/python-modules/pymupdf4llm/default.nix
index d1eb118e26b7..13ea6ea26916 100644
--- a/pkgs/development/python-modules/pymupdf4llm/default.nix
+++ b/pkgs/development/python-modules/pymupdf4llm/default.nix
@@ -4,25 +4,36 @@
   fetchFromGitHub,
   setuptools,
   pymupdf,
+  tabulate,
+  opencv-python,
 }:
 
 buildPythonPackage rec {
   pname = "pymupdf4llm";
-  version = "0.0.27";
+  version = "0.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymupdf";
-    repo = "RAG";
-    tag = "v${version}";
-    hash = "sha256-rezdDsjNCDetvrX3uvykYuL/y40MZnr0fFMvQY3JRr0=";
+    repo = "pymupdf4llm";
+    tag = version;
+    hash = "sha256-3D4EGTNTCU9umK1i7lZLAI0cS7RUdnagit3nqpMg3Ds=";
   };
 
   sourceRoot = "${src.name}/pymupdf4llm";
 
   build-system = [ setuptools ];
 
-  dependencies = [ pymupdf ];
+  dependencies = [
+    pymupdf
+    tabulate
+  ];
+
+  optional-dependencies = {
+    ocr = [ opencv-python ];
+    # TODO: We need to package `pymupdf-layout`
+    # layout = [ pymupdf-layout ];
+  };
 
   checkPhase = ''
     runHook preCheck
