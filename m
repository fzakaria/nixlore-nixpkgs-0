From: "suorcd" <fair.sand8703@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angie: skip nginx cross-compilation patches
Date: Sun, 30 Aug 2026 19:18:52 +0000
Message-ID: <558139.patch.764a70f8bbf3@nixpkgs.nixlore.dev>
In-Reply-To: <558139@nixpkgs.nixlore.dev>
References: <558139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558139/commits/764a70f8bbf3a4333d9f1f4f69a7d11ad0434f99
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OpenWrt cross-compilation patches in nginx/generic.nix (101-104)
are written against nginx's configure scripts, which cannot run their
probe binaries under cross. angie 1.12.1 refactored those scripts and
has its own cross support (--test-runner), so the patches no longer
apply and are not needed.

Add an applyCrossPatches opt-out to nginx/generic.nix and disable it
for angie. The argument now defaults to the platform predicate
(!buildPlatform.canExecute hostPlatform), so setting it means what it
says and the patch block no longer needs a second condition. Same-arch
static and LLVM builds (pkgsStatic, pkgsLLVM) run the probes natively,
so the patches are unnecessary there. True cross builds remain a
follow-up through angie's own --test-runner.

Assisted-by: Hermes Agent (deepseek-v4.1-flash)
---
 pkgs/servers/http/angie/default.nix | 1 +
 pkgs/servers/http/nginx/generic.nix | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
index 01e023c6d27f..55014bd69738 100644
--- a/pkgs/servers/http/angie/default.nix
+++ b/pkgs/servers/http/angie/default.nix
@@ -9,6 +9,7 @@
 
 callPackage ../nginx/generic.nix args rec {
   pname = "angie";
+  applyCrossPatches = false;
   version = "1.12.4";
 
   src = fetchurl {
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 0f0b6a032c62..d9566c5131e3 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -38,6 +38,7 @@ outer@{
   nativeBuildInputs ? [ ],
   buildInputs ? [ ],
   extraPatches ? [ ],
+  applyCrossPatches ? !stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   fixPatch ? p: p,
   postPatch ? null,
   preConfigure ? "",
@@ -251,7 +252,7 @@ mkDerivation {
       # Upstream may be against cross-compilation patches.
       # https://trac.nginx.org/nginx/ticket/2240 https://trac.nginx.org/nginx/ticket/1928#comment:6
       # That dev quit the project in 2024 so the stance could be different now.
-      ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      ++ lib.optionals applyCrossPatches [
         (fetchpatch {
           url = "https://raw.githubusercontent.com/openwrt/packages/c057dfb09c7027287c7862afab965a4cd95293a3/net/nginx/patches/102-sizeof_test_fix.patch";
           sha256 = "0i2k30ac8d7inj9l6bl0684kjglam2f68z8lf3xggcc2i5wzhh8a";
