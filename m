From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ramalama: add more optional dependencies
Date: Tue, 19 Aug 2025 01:57:58 +0000
Message-ID: <434884.patch.4053307c856c@nixpkgs.nixlore.dev>
In-Reply-To: <434884@nixpkgs.nixlore.dev>
References: <434884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434884/commits/4053307c856c5587530c2847cf5928c14a05032e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0. llama-cpp to infer directly on system, without containers.
1. mlx-lm for aarch64-darwin as an alternative inference engine.
2. huggingface-cli needed for some commands like `upload`.
---
 pkgs/by-name/ra/ramalama/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
index e064d7824700..4ae53f855b28 100644
--- a/pkgs/by-name/ra/ramalama/package.nix
+++ b/pkgs/by-name/ra/ramalama/package.nix
@@ -4,6 +4,9 @@
   fetchFromGitHub,
   go-md2man,
 
+  # TODO: switch to llama-cpp-vulkan when moltenvk is upgraded to 1.3.0:
+  # https://github.com/NixOS/nixpkgs/pull/434130
+  llama-cpp,
   podman,
   withPodman ? true,
 
@@ -42,7 +45,21 @@ python3.pkgs.buildPythonApplication rec {
 
   postInstall = lib.optionalString withPodman ''
     wrapProgram $out/bin/ramalama \
-      --prefix PATH : ${lib.makeBinPath [ podman ]}
+      --prefix PATH : ${
+        lib.makeBinPath (
+          [
+            llama-cpp
+            podman
+          ]
+          ++ (
+            with python3.pkgs;
+            [
+              huggingface-hub
+            ]
+            ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform mlx-lm) mlx-lm
+          )
+        )
+      }
   '';
 
   pythonImportsCheck = [
