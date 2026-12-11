From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] cpuminer: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:08:30 +0000
Message-ID: <600690.patch.1e780c80528a@nixpkgs.nixlore.dev>
In-Reply-To: <600690@nixpkgs.nixlore.dev>
References: <600690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600690/commits/1e780c80528a0b0b102d3912082c26a2e8ef5e9f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpuminer/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cpuminer/package.nix b/pkgs/by-name/cp/cpuminer/package.nix
index f8fc77cddc58..ba88b60ddad7 100644
--- a/pkgs/by-name/cp/cpuminer/package.nix
+++ b/pkgs/by-name/cp/cpuminer/package.nix
@@ -30,13 +30,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = if stdenv.cc.isClang then "${perl}/bin/perl ./nomacro.pl" else null;
 
-  nativeBuildInputs = [ autoreconfHook ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    curl # libcurl.m4
+  ];
   buildInputs = [
     curl
     jansson
   ];
 
-  configureFlags = [ "CFLAGS=-O3" ];
+  configureFlags = [
+    "CFLAGS=-O3"
+    "--with-libcurl=${lib.getDev curl}"
+  ];
 
   meta = {
     homepage = "https://github.com/pooler/cpuminer";
