From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.folium: fix tests with proj 9.8.1
Date: Fri, 15 May 2026 12:20:26 +0000
Message-ID: <520421.patch.84814df81397@nixpkgs.nixlore.dev>
In-Reply-To: <520421@nixpkgs.nixlore.dev>
References: <520421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520421/commits/84814df81397c2f447cb1c8da1e2d45b68254c16
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/folium/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/folium/default.nix b/pkgs/development/python-modules/folium/default.nix
index cb14e2af225c..326608205a04 100644
--- a/pkgs/development/python-modules/folium/default.nix
+++ b/pkgs/development/python-modules/folium/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   branca,
   fetchFromGitHub,
+  fetchpatch2,
   geodatasets,
   geopandas,
   jinja2,
@@ -31,6 +32,15 @@ buildPythonPackage rec {
     hash = "sha256-yLF4TdrMVEtWvGXZGbwa3OxCkdXMsN4m45rPrGDHlCU=";
   };
 
+  patches = [
+    # https://github.com/python-visualization/folium/pull/2223
+    (fetchpatch2 {
+      name = "folium-fix-tests-proj-9.8.1";
+      url = "https://github.com/python-visualization/folium/commit/b4ea8aa12d0808536c4f50b63eddd006e68680cb.patch?full_index=1";
+      hash = "sha256-e6PFvK/qAfVTPs8LF2XgojwFJ/s2PDrIuwEkxRUzSkE=";
+    })
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
