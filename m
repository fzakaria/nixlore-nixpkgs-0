From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] openvswitch: set and fix strictDeps
Date: Sun, 01 Feb 2026 07:41:36 +0000
Message-ID: <485860.patch.d69c5a720f7c@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/d69c5a720f7c232a3eda59338770cf44370aa320
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes

$ cat build/source/tests/ovs-pki.log
./utilities/ovs-pki.in: line 385: openssl: command not found
---
 pkgs/by-name/op/openvswitch/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index 9fdf5f43c9ea..8437f1011a78 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./patches/disable-bash-arg-completion-test.patch
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoconf
     automake
@@ -129,6 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [
     iproute2
+    openssl
   ]
   ++ (with python3.pkgs; [
     netaddr
