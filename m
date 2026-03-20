From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pgsanity: fix build
Date: Fri, 20 Mar 2026 12:45:26 +0000
Message-ID: <501622.patch.142ac26f278d@nixpkgs.nixlore.dev>
In-Reply-To: <501622@nixpkgs.nixlore.dev>
References: <501622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501622/commits/142ac26f278d873882dd47245e1b2ced37ba41cf
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgsanity/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pgsanity/default.nix b/pkgs/development/python-modules/pgsanity/default.nix
index 7ef9a4d74568..8def8bcf4592 100644
--- a/pkgs/development/python-modules/pgsanity/default.nix
+++ b/pkgs/development/python-modules/pgsanity/default.nix
@@ -4,18 +4,28 @@
   buildPythonPackage,
   postgresql,
   unittestCheckHook,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "pgsanity";
   version = "0.3.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-Po/DPQpk54w1gWOL9aArN6I8dmMb7uRYxuRMI6MIDKU=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.19,<0.9.0" uv_build
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
   nativeCheckInputs = [
     unittestCheckHook
   ];
