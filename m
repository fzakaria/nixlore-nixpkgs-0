From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.threadpool: drop
Date: Tue, 23 Dec 2025 03:49:04 +0000
Message-ID: <473484.patch.45bf3ec4c647@nixpkgs.nixlore.dev>
In-Reply-To: <473484@nixpkgs.nixlore.dev>
References: <473484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473484/commits/45bf3ec4c64757e129888eba4510f6aced56a67c
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/threadpool/default.nix     | 22 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 24 deletions(-)
 delete mode 100644 pkgs/development/python-modules/threadpool/default.nix

diff --git a/pkgs/development/python-modules/threadpool/default.nix b/pkgs/development/python-modules/threadpool/default.nix
deleted file mode 100644
index e14ee1d3ba3b..000000000000
--- a/pkgs/development/python-modules/threadpool/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "threadpool";
-  version = "1.3.2";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "197gzrxn9lbk0q1v079814c6s05cr4rwzyl6c1m6inkyif4yzr6c";
-  };
-
-  meta = {
-    homepage = "https://chrisarndt.de/projects/threadpool/";
-    description = "Easy to use object-oriented thread pool framework";
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d088cdef7c94..c687f7552270 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -478,6 +478,7 @@ mapAliases {
   Theano = throw "'Theano' has been renamed to/replaced by 'theano'"; # Converted to throw 2025-10-29
   TheanoWithCuda = throw "'TheanoWithCuda' has been renamed to/replaced by 'theanoWithCuda'"; # Converted to throw 2025-10-29
   TheanoWithoutCuda = throw "'TheanoWithoutCuda' has been renamed to/replaced by 'theanoWithoutCuda'"; # Converted to throw 2025-10-29
+  threadpool = throw "'threadpool' has been removed, since it is obsolete"; # Added 2026-01-09
   tikzplotlib = throw "tikzplotlib was removed because it is incompatible with recent versions of matplotlib and webcolors"; # added 2025-11-11
   torchtnt-nightly = throw "'torchtnt-nightly' was only needed as a test dependency for 'torcheval', but these tests are no longer run"; # added 2025-11-12
   torrent_parser = throw "'torrent_parser' has been renamed to/replaced by 'torrent-parser'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1cdfd4fe7b2a..bafd8e736fd2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18804,8 +18804,6 @@ self: super: with self; {
 
   threadloop = callPackage ../development/python-modules/threadloop { };
 
-  threadpool = callPackage ../development/python-modules/threadpool { };
-
   threadpoolctl = callPackage ../development/python-modules/threadpoolctl { };
 
   threat9-test-bed = callPackage ../development/python-modules/threat9-test-bed { };
