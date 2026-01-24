From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] brotab: replace susbstitution with pythonRelaxDeps
Date: Sat, 24 Jan 2026 18:05:12 +0000
Message-ID: <483416.patch.a22e908e854e@nixpkgs.nixlore.dev>
In-Reply-To: <483416@nixpkgs.nixlore.dev>
References: <483416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483416/commits/a22e908e854e880fe0907c1242c05450602489e8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brotab/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/br/brotab/package.nix b/pkgs/by-name/br/brotab/package.nix
index 90000a4e1264..a46bc6f3b482 100644
--- a/pkgs/by-name/br/brotab/package.nix
+++ b/pkgs/by-name/br/brotab/package.nix
@@ -37,12 +37,11 @@ python3Packages.buildPythonApplication rec {
     setuptools
   ];
 
-  postPatch = ''
-    substituteInPlace requirements/base.txt \
-      --replace-fail "Flask==2.0.2" "Flask>=2.0.2" \
-      --replace-fail "psutil==5.8.0" "psutil>=5.8.0" \
-      --replace-fail "requests==2.24.0" "requests>=2.24.0"
-  '';
+  pythonRelaxDeps = [
+    "flask"
+    "psutil"
+    "requests"
+  ];
 
   __darwinAllowLocalNetworking = true;
 
