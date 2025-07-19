From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.streamlit: allow to build against pyarrow 22+
Date: Sat, 19 Jul 2025 09:03:56 +0000
Message-ID: <426611.patch.2f57d5c636b4@nixpkgs.nixlore.dev>
In-Reply-To: <426611@nixpkgs.nixlore.dev>
References: <426611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426611/commits/2f57d5c636b4d470f1f8e18a6b13db763292a1d8
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/streamlit/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/streamlit/default.nix b/pkgs/development/python-modules/streamlit/default.nix
index fc155688f46a..853503a47413 100644
--- a/pkgs/development/python-modules/streamlit/default.nix
+++ b/pkgs/development/python-modules/streamlit/default.nix
@@ -7,6 +7,7 @@
   cachetools,
   click,
   fetchPypi,
+  fetchpatch2,
   gitpython,
   numpy,
   packaging,
@@ -38,6 +39,16 @@ buildPythonPackage rec {
     hash = "sha256-HnQqnAtpj0Zsb1v1jTM77aWh++jeZgdDl2eRtcFEbvY=";
   };
 
+  patches = [
+    # Allow pyarrow 22
+    (fetchpatch2 {
+      url = "https://github.com/streamlit/streamlit/commit/b9e1b875a948a0aa6e972edc6e86a4f89706e08c.diff?full_index=1";
+      stripLen = 1;
+      excludes = [ "tests/streamlit/data_test_cases.py" ];
+      hash = "sha256-qZau1XlP8Kf2hPtyFphJN4UEjbp0ZZYngFdRwXTVt3g=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
