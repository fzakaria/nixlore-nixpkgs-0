From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] darwin.doc_cmds: 66 -> 69
Date: Wed, 22 Oct 2025 00:37:30 +0000
Message-ID: <454402.patch.7d71e8cc0b0a@nixpkgs.nixlore.dev>
In-Reply-To: <454402@nixpkgs.nixlore.dev>
References: <454402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454402/commits/7d71e8cc0b0aecf6a0d603b97474d57a6350bdaf
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/doc_cmds/compare/doc_cmds-66...doc_cmds-69
---
 .../doc_cmds/package.nix                      | 21 ++++++++++++++++++-
 .../apple-source-releases/versions.json       |  4 ++--
 2 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/doc_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/doc_cmds/package.nix
index ec022deebdf2..493fabf82baf 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/doc_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/doc_cmds/package.nix
@@ -1,11 +1,28 @@
 {
   lib,
+  apple-sdk,
   mkAppleDerivation,
   pkg-config,
   shell_cmds,
+  stdenvNoCC,
   zlib,
 }:
 
+let
+  xnu = apple-sdk.sourceRelease "xnu";
+
+  privateHeaders = stdenvNoCC.mkDerivation {
+    name = "doc_cmds-deps-private-headers";
+
+    buildCommand = ''
+      install -D -m644 -t "$out/include/System/sys" \
+        '${xnu}/bsd/sys/codesign.h'
+
+      install -D -m644 -t "$out/include/kern" \
+        '${xnu}/osfmk/kern/cs_blobs.h'
+    '';
+  };
+in
 mkAppleDerivation {
   releaseName = "doc_cmds";
 
@@ -14,11 +31,13 @@ mkAppleDerivation {
     "man"
   ];
 
-  xcodeHash = "sha256-7/ADsfXTKqQhgratg2Twj7JgfFV0/U9rEvtsnX+NFPw=";
+  xcodeHash = "sha256-Nt6yHx3K8OkrdSWuX9s+JJIkeA5S6HDBAtTtrEjbk4w=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ zlib ];
 
+  env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
+
   postInstall = ''
     HOST_PATH='${lib.getBin shell_cmds}/bin' patchShebangs --host "$out/libexec"
   '';
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index 2ce180c55632..62ac76e16da2 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -44,8 +44,8 @@
     "version": "737.140.4"
   },
   "doc_cmds": {
-    "hash": "sha256-/Mf+RhaTU9O5i95gddZ2h9eDjLezwj3nP6FvryMF54E=",
-    "version": "66"
+    "hash": "sha256-nnwKXKKjgJXcLCArD38Dme2L1WyR1U0rwn7zI+NCftw=",
+    "version": "69"
   },
   "dyld": {
     "hash": "sha256-DDhV7X81nhd3oeJuICEvF8FU43yE/afQ/LYgDNtXswA=",
