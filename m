From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radian: fix startup after rchitect re-exec
Date: Sun, 08 Nov 2026 11:59:59 +0000
Message-ID: <584913.patch.f56cce2b4384@nixpkgs.nixlore.dev>
In-Reply-To: <584913@nixpkgs.nixlore.dev>
References: <584913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584913/commits/f56cce2b4384cb0afa91d76b8764059df3586a2f
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radian/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ra/radian/package.nix b/pkgs/by-name/ra/radian/package.nix
index 4059e62bab56..2e2c338a7c38 100644
--- a/pkgs/by-name/ra/radian/package.nix
+++ b/pkgs/by-name/ra/radian/package.nix
@@ -60,6 +60,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "--set"
     "R_HOME"
     "${R}/lib/R"
+    "--prefix"
+    "PYTHONPATH"
+    ":"
+    "${placeholder "out"}/${python3Packages.python.sitePackages}:${python3Packages.makePythonPath finalAttrs.propagatedBuildInputs}"
   ];
 
   preCheck = ''
