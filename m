From: "Vinso" <8vinso8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boxflat: remove obsolete workarounds
Date: Sat, 07 Nov 2026 13:34:41 +0000
Message-ID: <584487.patch.cf826e2c4836@nixpkgs.nixlore.dev>
In-Reply-To: <584487@nixpkgs.nixlore.dev>
References: <584487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584487/commits/cf826e2c483645a7309e0f2e8c159a42550d6152
X-GitHub-Login: 8Vinso8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boxflat/package.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/by-name/bo/boxflat/package.nix b/pkgs/by-name/bo/boxflat/package.nix
index b65151b44e88..28c9b08d0b40 100644
--- a/pkgs/by-name/bo/boxflat/package.nix
+++ b/pkgs/by-name/bo/boxflat/package.nix
@@ -58,8 +58,7 @@ python3Packages.buildPythonPackage (finalAttrs: {
   ];
 
   preBuild = ''
-    substituteInPlace boxflat/app.py \
-      --replace-fail 'if udev_exists and rules_version >= 2:' 'if udev_exists:'
+    cp entrypoint.py boxflat/entrypoint.py
 
     cat > setup.py << EOF
     from setuptools import setup
@@ -67,14 +66,6 @@ python3Packages.buildPythonPackage (finalAttrs: {
     with open('requirements.txt') as f:
         install_requires = f.read().splitlines()
 
-    with open('entrypoint.py') as f:
-        content = f.read()
-
-    with open('boxflat/entrypoint.py', 'w') as f:
-        f.write("def main():\n")
-        for line in content.splitlines():
-            f.write("    " + line + "\n")
-
     setup(
       name='boxflat',
       packages=['boxflat', 'boxflat.panels', 'boxflat.widgets'],
