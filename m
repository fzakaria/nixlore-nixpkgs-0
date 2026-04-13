From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: remove util-linuxMinimal assertion when building for Linux
Date: Mon, 13 Apr 2026 07:34:35 +0000
Message-ID: <509478.patch.9da8edf8648b@nixpkgs.nixlore.dev>
In-Reply-To: <509478@nixpkgs.nixlore.dev>
References: <509478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509478/commits/9da8edf8648b93099d8e41f08ca003e36adac478
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to 868eb8301916d, this assertion was introduced when glib
started requiring this dependency by default due to libmount. However,
it still supports building without libmount and without this dependency
on Linux and this assertion prohibits doing this using overrides.

This changes fixes that and does not affect the builds output.

```
% nix-build -A glib
[...]
/nix/store/c6p0n1xsd7zj2dnxm2d4m85nx5fgbjbj-glib-2.88.3-bin
% git checkout HEAD^
[...]
% nix-build -A glib
/nix/store/c6p0n1xsd7zj2dnxm2d4m85nx5fgbjbj-glib-2.88.3-bin
%
```
---
 pkgs/by-name/gl/glib/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index d504331900ce..45f1a1c85d8a 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -23,7 +23,7 @@
   docutils,
   gi-docgen,
   # use util-linuxMinimal to avoid circular dependency (util-linux, systemd, glib)
-  util-linuxMinimal ? null,
+  util-linuxMinimal,
   buildPackages,
 
   # this is just for tests (not in the closure of any regular package)
@@ -43,8 +43,6 @@
     && stdenv.hostPlatform.isLittleEndian == stdenv.buildPlatform.isLittleEndian,
 }:
 
-assert stdenv.hostPlatform.isLinux -> util-linuxMinimal != null;
-
 let
   glib-untested = glib.overrideAttrs { doCheck = false; };
   # break dependency cycles
