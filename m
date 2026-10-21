From: "Vinso" <8vinso8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] boxflat: 1.35.5 -> 1.37.1
Date: Wed, 21 Oct 2026 23:01:34 +0000
Message-ID: <577096.patch.79c5ae152172@nixpkgs.nixlore.dev>
In-Reply-To: <577096@nixpkgs.nixlore.dev>
References: <577096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577096/commits/79c5ae1521725367e7a4706da2e35a9b284afcd4
X-GitHub-Login: 8Vinso8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/by-name/bo/boxflat/package.nix | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bo/boxflat/package.nix b/pkgs/by-name/bo/boxflat/package.nix
index 67073d2c1d3e..e5ccdefdcded 100644
--- a/pkgs/by-name/bo/boxflat/package.nix
+++ b/pkgs/by-name/bo/boxflat/package.nix
@@ -14,14 +14,14 @@
 
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "boxflat";
-  version = "1.35.5";
+  version = "1.37.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lawstorant";
     repo = "boxflat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R03mQIsa6T1ApV8SMWvilBfiCGcAWvyZ5hDDgAuGd6s=";
+    hash = "sha256-509wOfzfbiMujaM8kaPHoWk8IhYlrgZnyom2PQpRqss=";
   };
 
   build-system = [ python3Packages.setuptools ];
@@ -36,6 +36,8 @@ python3Packages.buildPythonPackage (finalAttrs: {
     python3Packages.pycairo
     python3Packages.pygobject3
     python3Packages.evdev
+    python3Packages.dbus-python
+    python3Packages.trayer
   ];
 
   nativeBuildInputs = [
@@ -51,17 +53,27 @@ python3Packages.buildPythonPackage (finalAttrs: {
     "pycairo"
     "pygobject"
     "PyYAML"
+    "dbus-python"
+    "trayer"
   ];
 
   preBuild = ''
+    substituteInPlace boxflat/app.py \
+      --replace-fail 'if udev_exists and rules_version >= 2:' 'if udev_exists:'
+
     cat > setup.py << EOF
-    import shutil
     from setuptools import setup
 
     with open('requirements.txt') as f:
         install_requires = f.read().splitlines()
 
-    shutil.copyfile('entrypoint.py', 'boxflat/entrypoint.py')
+    with open('entrypoint.py') as f:
+        content = f.read()
+
+    with open('boxflat/entrypoint.py', 'w') as f:
+        f.write("def main():\n")
+        for line in content.splitlines():
+            f.write("    " + line + "\n")
 
     setup(
       name='boxflat',
@@ -120,7 +132,10 @@ python3Packages.buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/Lawstorant/boxflat/releases/tag/v${finalAttrs.version}";
     description = "Control your Moza gear settings";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ racci ];
+    maintainers = with lib.maintainers; [
+      racci
+      vinso
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "boxflat";
   };
