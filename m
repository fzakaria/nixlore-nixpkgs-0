From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cppclean: fix build error with python 3.14
Date: Sun, 13 Sep 2026 14:24:47 +0000
Message-ID: <562902.patch.2be94476c42d@nixpkgs.nixlore.dev>
In-Reply-To: <562902@nixpkgs.nixlore.dev>
References: <562902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562902/commits/2be94476c42d87eac4bd1655ae0f5fe03867ac40
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cppclean/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cp/cppclean/package.nix b/pkgs/by-name/cp/cppclean/package.nix
index a900b96dbd5d..ab8fc5083d47 100644
--- a/pkgs/by-name/cp/cppclean/package.nix
+++ b/pkgs/by-name/cp/cppclean/package.nix
@@ -20,6 +20,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     patchShebangs .
   '';
 
+  postPatch = ''
+    # Fix Python 3.14 compat
+    substituteInPlace setup.py \
+      --replace-fail 'value.s' 'value.value'
+  '';
+
   build-system = with python3Packages; [
     setuptools
   ];
