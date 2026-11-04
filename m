From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.cuda-bindings: use 13.4.4 with CUDA 13.5
Date: Wed, 04 Nov 2026 17:17:38 +0000
Message-ID: <583245.patch.24611d281bac@nixpkgs.nixlore.dev>
In-Reply-To: <583245@nixpkgs.nixlore.dev>
References: <583245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583245/commits/24611d281bac7d3885a300d0d70480c538fa6b8d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no cuda-bindings release for CUDA 13.5 yet, so evaluating
cuda-bindings, and everything that depends on it, failed with
"Unsupported cuda-bindings version: 13.5" once CUDA 13.5 became the
default. Since 13.4, the bindings are pre-generated instead of being
generated from the CUDA headers at build time, so 13.4.4 builds against
CUDA 13.5 and uses only the CUDA 13.4 APIs, which CUDA 13.5 still
provides.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/cuda-bindings/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
index d5053d73870b..7b2f39a7e13a 100644
--- a/pkgs/development/python-modules/cuda-bindings/default.nix
+++ b/pkgs/development/python-modules/cuda-bindings/default.nix
@@ -69,6 +69,9 @@ let
       "13.2" = import ./13_2.nix args;
       "13.3" = import ./13_3.nix args;
       "13.4" = import ./13_4.nix args;
+      # There is no cuda-bindings release for CUDA 13.5 yet. Since 13.4, the bindings are pre-generated, so 13.4.x
+      # builds against CUDA 13.5 and uses only the APIs of CUDA 13.4, which CUDA 13.5 still provides.
+      "13.5" = import ./13_4.nix args;
     }
     .${cudaVersion} or (throw "Unsupported cuda-bindings version: ${cudaVersion}");
 
