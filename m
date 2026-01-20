From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_libvmi:_0.14.0-unstable-2025-12-17_=E2=86=92_0.14.0?= =?utf-8?q?-unstable-2026-01-04?=
Date: Tue, 20 Jan 2026 17:20:46 +0000
Message-ID: <482010.patch.688c54597a18@nixpkgs.nixlore.dev>
In-Reply-To: <482010@nixpkgs.nixlore.dev>
References: <482010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482010/commits/688c54597a18f267210b091879ac988c7f8377cd
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvmi/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libvmi/package.nix b/pkgs/by-name/li/libvmi/package.nix
index b9fa32d99f22..53680ff18971 100644
--- a/pkgs/by-name/li/libvmi/package.nix
+++ b/pkgs/by-name/li/libvmi/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   unstableGitUpdater,
   autoreconfHook,
   autoconf-archive,
@@ -24,20 +25,28 @@
 
 let
   pname = "libvmi";
-  version = "0.14.0-unstable-2025-12-17";
+  version = "0.14.0-unstable-2026-01-04";
   libVersion = "0.0.15";
 
   src = fetchFromGitHub {
     owner = "libvmi";
     repo = "libvmi";
-    rev = "77a677aa6621927495f1954eded11e601937798b";
-    hash = "sha256-qwZEU41xhY/prgD72CBOKcQ4GqujXeMlUU+NDRJ9U3M=";
+    rev = "82bbee6c378da854d07887048b06dc4ee8e20d6a";
+    hash = "sha256-PGILZdVdY3MyfvYW8h4NGeB4XgwL02oKdl4RAR1OkqA=";
   };
 in
 
 stdenv.mkDerivation {
   inherit pname version src;
 
+  patches = [
+    # Compatibility with GCC 15
+    (fetchpatch {
+      url = "https://github.com/libvmi/libvmi/commit/9deb49d17e7e675158ed3b19d405792254e22bdf.patch";
+      hash = "sha256-stjbHogH6JpCu3hTR+UUJGzUeq1TOWZPc8ocjUA7t/g=";
+    })
+  ];
+
   outputs = [
     "out"
     "lib"
