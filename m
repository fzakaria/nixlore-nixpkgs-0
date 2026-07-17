From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beets-filetote: remove unneeded check inputs
Date: Fri, 17 Jul 2026 23:09:11 +0000
Message-ID: <543082.patch.083d79ca3430@nixpkgs.nixlore.dev>
In-Reply-To: <543082@nixpkgs.nixlore.dev>
References: <543082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543082/commits/083d79ca343013c9883cb2c9a2aa530aae5bdf69
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of those is actually needed for testing. `mediafile` is listed as a
dependency, which should propagate to the check phase anyways as far as I
know.
---
 pkgs/development/python-modules/beets-filetote/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
index 7f9883e664ac..9c3684b02935 100644
--- a/pkgs/development/python-modules/beets-filetote/default.nix
+++ b/pkgs/development/python-modules/beets-filetote/default.nix
@@ -11,10 +11,7 @@
 
   # tests
   pytestCheckHook,
-  beets-audible,
   mediafile,
-  reflink,
-  toml,
   typeguard,
   writableTmpDirAsHomeHook,
 }:
@@ -50,10 +47,6 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytestCheckHook
-    beets-audible
-    mediafile
-    reflink
-    toml
     typeguard
     writableTmpDirAsHomeHook
   ];
