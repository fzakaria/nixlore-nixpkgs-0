From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.writeGpuTestPython: support structured attributes
Date: Sun, 22 Nov 2026 22:00:15 +0000
Message-ID: <591875.patch.7eecd60faf44@nixpkgs.nixlore.dev>
In-Reply-To: <591875@nixpkgs.nixlore.dev>
References: <591875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591875/commits/7eecd60faf4462a352c9d600d7b9acccb8bc4fa3
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.2-sol)
---
 pkgs/development/cuda-modules/packages/writeGpuTestPython.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/writeGpuTestPython.nix b/pkgs/development/cuda-modules/packages/writeGpuTestPython.nix
index ea7a52e6fe2c..694eabb67396 100644
--- a/pkgs/development/cuda-modules/packages/writeGpuTestPython.nix
+++ b/pkgs/development/cuda-modules/packages/writeGpuTestPython.nix
@@ -1,6 +1,7 @@
 {
   lib,
   runCommand,
+  writeText,
   python3Packages,
   makeWrapper,
   writableTmpDirAsHomeHook,
@@ -35,9 +36,8 @@ let
           "name"
         ]
         // {
-          inherit content;
+          contentPath = writeText "${name}.py" content;
           nativeBuildInputs = args.nativeBuildInputs or [ ] ++ [ makeWrapper ];
-          passAsFile = args.passAsFile or [ ] ++ [ "content" ];
         }
       )
       ''
