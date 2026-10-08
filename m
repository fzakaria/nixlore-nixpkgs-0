From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.py-key-value-aio: relax uv-build constraint
Date: Thu, 08 Oct 2026 18:09:43 +0000
Message-ID: <571813.patch.e73537c263d7@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/e73537c263d7f6577901a1da60c996071abc4de2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-key-value-aio/default.nix          | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/py-key-value-aio/default.nix b/pkgs/development/python-modules/py-key-value-aio/default.nix
index 1347c520d6e9..55601d9f4916 100644
--- a/pkgs/development/python-modules/py-key-value-aio/default.nix
+++ b/pkgs/development/python-modules/py-key-value-aio/default.nix
@@ -75,12 +75,11 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail \
-        '"-n=auto",' \
-        ""
-    substituteInPlace pyproject.toml \
+        '"-n=auto",' "" \
+      --replace-fail \
+        '"--dist=loadfile",' "" \
       --replace-fail \
-        '"--dist=loadfile",' \
-        ""
+        "uv_build>=0.11.4,<0.12" uv_build
   '';
 
   build-system = [
