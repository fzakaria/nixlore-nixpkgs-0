From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python3Packages.fusepy: fix fuse3 library name
Date: Sun, 25 Oct 2026 14:53:29 +0000
Message-ID: <578828.patch.6e9963290cec@nixpkgs.nixlore.dev>
In-Reply-To: <578828@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828/commits/6e9963290cecacae345d2f613f305f736807cdc7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fusepy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fusepy/default.nix b/pkgs/development/python-modules/fusepy/default.nix
index 51691711da24..188ac9a75fff 100644
--- a/pkgs/development/python-modules/fusepy/default.nix
+++ b/pkgs/development/python-modules/fusepy/default.nix
@@ -20,8 +20,8 @@ buildPythonPackage (finalAttrs: {
   # On macOS, users are expected to install macFUSE. This means fusepy should
   # be able to find libfuse in /usr/local/lib.
   patchPhase = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    substituteInPlace fuse.py --replace \
-      "find_library('fuse')" "'${lib.getLib pkgs.fuse}/lib/libfuse.so'"
+    substituteInPlace fuse.py --replace-fail \
+      "find_library('fuse')" "'${lib.getLib pkgs.fuse3}/lib/libfuse3.so'"
   '';
 
   build-system = [ setuptools ];
