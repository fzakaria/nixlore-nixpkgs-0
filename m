From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.scancode-toolkit: make use of writableTmpDirAsHomeHook
Date: Sat, 13 Sep 2025 17:07:07 +0000
Message-ID: <442675.patch.8cffeac108fe@nixpkgs.nixlore.dev>
In-Reply-To: <442675@nixpkgs.nixlore.dev>
References: <442675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442675/commits/8cffeac108fe8a4cf35f34dd9029679db6d15240
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scancode-toolkit/default.nix           | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
index bd89b5a31047..089c4af137e1 100644
--- a/pkgs/development/python-modules/scancode-toolkit/default.nix
+++ b/pkgs/development/python-modules/scancode-toolkit/default.nix
@@ -55,6 +55,7 @@
   typecode,
   typecode-libmagic,
   urlpy,
+  writableTmpDirAsHomeHook,
   xmltodict,
   zipp,
 }:
@@ -130,12 +131,13 @@ buildPythonPackage rec {
   ]
   ++ lib.optionals (pythonOlder "3.9") [ zipp ];
 
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # Importing scancode needs a writeable home, and preCheck happens in between
-  # pythonImportsCheckPhase and pytestCheckPhase.
   postInstall = ''
-    export HOME=$(mktemp -d)
   '';
 
   pythonImportsCheck = [ "scancode" ];
