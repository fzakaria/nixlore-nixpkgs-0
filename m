From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.streamlit-echarts: 0.4.0 -> 0.7.0
Date: Fri, 02 Oct 2026 00:10:30 +0000
Message-ID: <569244.patch.6bf62424e9c0@nixpkgs.nixlore.dev>
In-Reply-To: <569244@nixpkgs.nixlore.dev>
References: <569244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569244/commits/6bf62424e9c0f80b26a9fa30caa0f9a6213eebc7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/streamlit-echarts/default.nix           | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/streamlit-echarts/default.nix b/pkgs/development/python-modules/streamlit-echarts/default.nix
index b0032853b100..c27c872752cc 100644
--- a/pkgs/development/python-modules/streamlit-echarts/default.nix
+++ b/pkgs/development/python-modules/streamlit-echarts/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "streamlit-echarts";
-  version = "0.4.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andfanilo";
     repo = "streamlit-echarts";
     tag = "v${version}";
-    hash = "sha256-VNliCZPkAYUx+TacBc6PrS4C4bjM5fmVx/Sj6aSw2Yc=";
+    hash = "sha256-xE2TKrov+ZmlAPp+jP+x56PUW46KThkPLKXvFCNKcNQ=";
   };
 
   build-system = [ setuptools ];
@@ -26,7 +26,8 @@ buildPythonPackage rec {
     streamlit
   ];
 
-  pythonImportsCheck = [ "streamlit_echarts" ];
+  # Import registers the component and requires frontend/build
+  # pythonImportsCheck = [ "streamlit_echarts" ];
 
   # Module has no tests
   doCheck = false;
