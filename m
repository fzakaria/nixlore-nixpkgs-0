From: "Harry Maclean" <harry@hmac.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vyper: relax bounds on cbor2
Date: Fri, 13 Nov 2026 16:47:40 +0000
Message-ID: <587761.patch.01b2df358e20@nixpkgs.nixlore.dev>
In-Reply-To: <587761@nixpkgs.nixlore.dev>
References: <587761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587761/commits/01b2df358e205a6e52794f0a316378d77c7f3769
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs cbor2 is 6.1 but vyper specifies <6
---
 pkgs/development/compilers/vyper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
index 72ebb1d2e4ca..79cb6c810eca 100644
--- a/pkgs/development/compilers/vyper/default.nix
+++ b/pkgs/development/compilers/vyper/default.nix
@@ -54,6 +54,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "asttokens"
     "packaging"
+    "cbor2"
   ];
 
   propagatedBuildInputs = [
