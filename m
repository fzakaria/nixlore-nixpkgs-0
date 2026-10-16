From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scipy: Fix cross compilation pulling in native python
Date: Fri, 16 Oct 2026 15:43:37 +0000
Message-ID: <574883.patch.7adb3d5c8947@nixpkgs.nixlore.dev>
In-Reply-To: <574883@nixpkgs.nixlore.dev>
References: <574883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574883/commits/7adb3d5c894768b05a2958378d692cbbf7888c0d
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index aa3d58c5ddda..71b2cf8d75ef 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -187,7 +187,7 @@ buildPythonPackage (finalAttrs: {
   # remove references to dev dependencies
   postInstall = ''
     nuke-refs $out/${python.sitePackages}/scipy/__config__.py
-    rm $out/${python.sitePackages}/scipy/__pycache__/__config__.*.opt-1.pyc
+    rm $out/${python.sitePackages}/scipy/__pycache__/__config__.*.pyc
   '';
 
   preCheck = ''
