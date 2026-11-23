From: =?utf-8?q?Samu_N=C3=A9meth?= <nemeth.samu.0202@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qtile: missing test dependency, incorrect name
Date: Mon, 23 Nov 2026 06:14:30 +0000
Message-ID: <591983.patch.9335890e3845@nixpkgs.nixlore.dev>
In-Reply-To: <591983@nixpkgs.nixlore.dev>
References: <591983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591983/commits/9335890e384555457be469f0773da91d4d74f320
X-GitHub-Login: samunemeth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a missing test dependency, `pytest-timeout`. Corrected an
incorrect name that remained after copying a file.
---
 nixos/tests/qtile/config.nix                      | 2 +-
 pkgs/development/python-modules/qtile/default.nix | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/qtile/config.nix b/nixos/tests/qtile/config.nix
index c2d74b95f35a..d5ee7c5b752f 100644
--- a/nixos/tests/qtile/config.nix
+++ b/nixos/tests/qtile/config.nix
@@ -3,7 +3,7 @@
   fetchurl,
 }:
 stdenvNoCC.mkDerivation {
-  name = "qtile-extras-config";
+  name = "qtile-config";
   version = "0.0.1";
 
   src = fetchurl {
diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index d9a67cf0b454..c6ace73e8465 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -53,6 +53,7 @@
   pytest-asyncio,
   pytest-httpbin,
   pytest-rerunfailures,
+  pytest-timeout,
   writableTmpDirAsHomeHook,
   anyio,
   fontconfig,
@@ -156,6 +157,7 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytest-httpbin
     pytest-rerunfailures
+    pytest-timeout
     writableTmpDirAsHomeHook
     anyio
     gdk-pixbuf
