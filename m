From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gradio: fix build with Pillow 13
Date: Tue, 10 Nov 2026 16:40:42 +0000
Message-ID: <586238.patch.8ab7f29d4d33@nixpkgs.nixlore.dev>
In-Reply-To: <586238@nixpkgs.nixlore.dev>
References: <586238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586238/commits/8ab7f29d4d33817d66b3d4f4d72c4a53323fb10e
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gradio/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index bc4ed5ae3b28..710928ee543c 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   pythonAtLeast,
   writeScript,
   writeShellScriptBin,
@@ -97,6 +98,10 @@ buildPythonPackage (finalAttrs: {
     # build output, which fails offline.
     # Copy it (and its dependency closure) from the already-fetched pnpm workspace.
     ./dont-npm-install-http-proxy.patch
+    (fetchpatch2 {
+      url = "https://github.com/gradio-app/gradio/commit/1028366300f10b26f0b54a1d6cda6d520895acbb.patch?full_index=1";
+      hash = "sha256-YxydWMCZTczvIMa3P2W6wwYqX3bTX7LMMUNp98DQMRE=";
+    })
   ];
 
   pnpmDeps = fetchPnpmDeps {
