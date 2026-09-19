From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fix hashes from worker build logs
Date: Sat, 19 Sep 2026 14:28:39 +0000
Message-ID: <564944.patch.145315c8b220@nixpkgs.nixlore.dev>
In-Reply-To: <564944@nixpkgs.nixlore.dev>
References: <564944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564944/commits/145315c8b22003231c65db6f5a6b95ef224d63d6
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

parsing/gel sdists take file hashes (not unpacked-tree hashes);
gel-server cargo vendor hash from the review worker.

Assisted-by: OpenCode (Muse Spark)
---
 pkgs/by-name/ge/gel-server/package.nix              | 3 +--
 pkgs/development/python-modules/gel/default.nix     | 2 +-
 pkgs/development/python-modules/parsing/default.nix | 2 +-
 3 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ge/gel-server/package.nix b/pkgs/by-name/ge/gel-server/package.nix
index ac4800098fbe..b6f5942a30ab 100644
--- a/pkgs/by-name/ge/gel-server/package.nix
+++ b/pkgs/by-name/ge/gel-server/package.nix
@@ -53,8 +53,7 @@ python312Packages.buildPythonApplication rec {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     name = "${pname}-${version}-cargo-deps";
-    # Resolved from the first worker build log (standard fakeHash flow).
-    hash = lib.fakeHash;
+    hash = "sha256-6Ll2PjKEeU2zxxq3QVaYbj/VmP5xlyx4S/T42OeZE64=";
   };
 
   build-system = with python312Packages; [
diff --git a/pkgs/development/python-modules/gel/default.nix b/pkgs/development/python-modules/gel/default.nix
index 368fea70fff9..eab2738f9bf6 100644
--- a/pkgs/development/python-modules/gel/default.nix
+++ b/pkgs/development/python-modules/gel/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-HarnVvWRDIxjlPAuabrzBM450IreKmMkvqCOn2lW5kE=";
+    hash = "sha256-LsfT63Jv+rxPkZDbxurY0MrLy4J+nC836aGyh5i9p/k=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/parsing/default.nix b/pkgs/development/python-modules/parsing/default.nix
index f12d90fdcc49..ac3db5da772a 100644
--- a/pkgs/development/python-modules/parsing/default.nix
+++ b/pkgs/development/python-modules/parsing/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-iCtcON9AyCdlwEIYP41I/K4wUCNp6w/wwzBqLPcpodg=";
+    hash = "sha256-CP8ZQhU2be/qJuiys2Q2PNzQ0+RktCsdSbuGx2QspQQ=";
   };
 
   build-system = [setuptools];
