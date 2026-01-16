From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cl: build with rebar3
Date: Fri, 16 Jan 2026 00:00:20 +0000
Message-ID: <480528.patch.42ebc2e2e579@nixpkgs.nixlore.dev>
In-Reply-To: <480528@nixpkgs.nixlore.dev>
References: <480528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480528/commits/42ebc2e2e579a96018aaf9051f499c26970583eb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/cl/package.nix b/pkgs/by-name/cl/cl/package.nix
index aabbb6630cd8..33f19af1798b 100644
--- a/pkgs/by-name/cl/cl/package.nix
+++ b/pkgs/by-name/cl/cl/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  rebar,
+  rebar3,
   erlang,
   opencl-headers,
   ocl-icd,
@@ -22,18 +22,18 @@ stdenv.mkDerivation rec {
   # https://github.com/tonyrog/cl/issues/39
   postPatch = ''
     substituteInPlace c_src/Makefile \
-      --replace "-m64" ""
+      --replace-fail "-m64" ""
   '';
 
   buildInputs = [
     erlang
-    rebar
+    rebar3
     opencl-headers
     ocl-icd
   ];
 
   buildPhase = ''
-    rebar compile
+    rebar3 compile
   '';
 
   # 'cp' line taken from Arch recipe
