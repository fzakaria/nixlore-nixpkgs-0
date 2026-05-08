From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adb-enhanced: patch dependencies to fix build
Date: Fri, 08 May 2026 21:41:41 +0000
Message-ID: <518195.patch.265f5b05dbbc@nixpkgs.nixlore.dev>
In-Reply-To: <518195@nixpkgs.nixlore.dev>
References: <518195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518195/commits/265f5b05dbbc13535910ecf3e5179323d354d4ce
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

given how infrequently psutil releases, I've decided not to use `pythonRelaxDeps` in case the pin is actually relevant (or becomes relevant in the future)
---
 pkgs/development/python-modules/adb-enhanced/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/adb-enhanced/default.nix b/pkgs/development/python-modules/adb-enhanced/default.nix
index 0b732f51a227..bf0e1b8a7298 100644
--- a/pkgs/development/python-modules/adb-enhanced/default.nix
+++ b/pkgs/development/python-modules/adb-enhanced/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   docopt,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   jdk11,
   psutil,
@@ -19,6 +20,13 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     hash = "sha256-YuQgz3WeN50hg/IgdoNV61St9gpu6lcgFfKCfI/ENl0=";
   };
+  patches = [
+    # psutil==7.2.1 -> psutil==7.2.2
+    (fetchpatch {
+      url = "https://github.com/ashishb/adb-enhanced/pull/337.patch";
+      hash = "sha256-BRpdgLS6CNkmyj+OwnIaqfkmz1jzZg/qtoiN32jUIog=";
+    })
+  ];
 
   build-system = [ setuptools ];
 
