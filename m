From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _3proxy: run test suite
Date: Fri, 16 Oct 2026 16:03:01 +0000
Message-ID: <574891.patch.d3cfce79fd1a@nixpkgs.nixlore.dev>
In-Reply-To: <574891@nixpkgs.nixlore.dev>
References: <574891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574891/commits/d3cfce79fd1ade3e7d3663c6cb35de42654aa034
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3proxy/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/_3/_3proxy/package.nix b/pkgs/by-name/_3/_3proxy/package.nix
index 21f4e491f759..35a53efdaa13 100644
--- a/pkgs/by-name/_3/_3proxy/package.nix
+++ b/pkgs/by-name/_3/_3proxy/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pcre2,
+  python3,
   nixosTests,
 }:
 
@@ -19,6 +20,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ pcre2 ];
 
+  nativeCheckInputs = [ python3 ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    python3 tests/run.py -v
+    runHook postCheck
+  '';
+
   # They use 'install -s', that calls the native strip instead of the cross.
   # Don't strip binary on install, we strip it on fixup phase anyway.
   postPatch = ''
