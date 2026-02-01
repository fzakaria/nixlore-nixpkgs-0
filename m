From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch: set and fix strictDeps
Date: Sun, 01 Feb 2026 19:06:13 +0000
Message-ID: <485999.patch.5a40dc747f78@nixpkgs.nixlore.dev>
In-Reply-To: <485999@nixpkgs.nixlore.dev>
References: <485999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485999/commits/5a40dc747f78e8f6bc354732279b93be662feffd
X-GitHub-Login: SFrijters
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
