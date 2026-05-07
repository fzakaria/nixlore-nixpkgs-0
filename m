From: "Noodlez1232" <ghacc@nathanielbarragan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joycond-cemuhook: 0-unstable-2023-08-09 -> 0-unstable-2024-12-27
Date: Thu, 07 May 2026 18:48:42 +0000
Message-ID: <517781.patch.84f00a2ddced@nixpkgs.nixlore.dev>
In-Reply-To: <517781@nixpkgs.nixlore.dev>
References: <517781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517781/commits/84f00a2ddcedb87aecae016f00667d119efe18e4
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joycond-cemuhook/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/jo/joycond-cemuhook/package.nix b/pkgs/by-name/jo/joycond-cemuhook/package.nix
index 4f0c09a4d14b..18ef1460330c 100644
--- a/pkgs/by-name/jo/joycond-cemuhook/package.nix
+++ b/pkgs/by-name/jo/joycond-cemuhook/package.nix
@@ -6,31 +6,35 @@
 
 python3Packages.buildPythonApplication {
   pname = "joycond-cemuhook";
-  version = "0-unstable-2023-08-09";
+  version = "0-unstable-2024-12-27";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joaorb64";
     repo = "joycond-cemuhook";
-    rev = "3c0e07374ff431a0f8ae70dbb0b5a62fb3de06ee";
-    hash = "sha256-K24CEmYWhgkvVX4geg2bylH8TSvHIpsWjsPwY5BpquI=";
+    rev = "fc2f29e22640b6615a32941cbdc03d41e3ee6f26";
+    hash = "sha256-ud9X+GfVzoPQM4bSDzczgrn8rJRmXy7tT6mBY3BNnFA=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'setuptools-git-versioning<2' 'setuptools-git-versioning'
+      --replace-fail 'setuptools-git-versioning<2' "setuptools-git-versioning"
   '';
 
   build-system = with python3Packages; [
     setuptools
+    wheel
     setuptools-git-versioning
   ];
 
   dependencies = with python3Packages; [
-    dbus-python
     evdev
     pyudev
+    dbus-python
     termcolor
+    pygobject-stubs
+    # Not explicitly stated, but required
+    pygobject3
   ];
 
   meta = {
