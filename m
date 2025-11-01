From: =?utf-8?q?=C5=81ukasz_Krenski?= <sakulk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boxflat: fix build by unrestricting PyYAML dependency
Date: Sat, 01 Nov 2025 10:07:28 +0000
Message-ID: <457500.patch.80f6d95b3496@nixpkgs.nixlore.dev>
In-Reply-To: <457500@nixpkgs.nixlore.dev>
References: <457500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457500/commits/80f6d95b34962ea7c0628c58d964a06e693201d0
X-GitHub-Login: SakulK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boxflat/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bo/boxflat/package.nix b/pkgs/by-name/bo/boxflat/package.nix
index 991bb43dc7f4..0a39c938d4db 100644
--- a/pkgs/by-name/bo/boxflat/package.nix
+++ b/pkgs/by-name/bo/boxflat/package.nix
@@ -45,12 +45,12 @@ python3Packages.buildPythonPackage rec {
     udevCheckHook
   ];
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-        --replace-fail "psutil==6.1.0" "psutil" \
-        --replace-fail "evdev==1.7.1" "evdev" \
-        --replace-fail "pycairo==1.27.0" "pycairo"
-  '';
+  pythonRelaxDeps = [
+    "psutil"
+    "evdev"
+    "pycairo"
+    "PyYAML"
+  ];
 
   preBuild = ''
     cat > setup.py << EOF
