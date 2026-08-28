From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/82] ocf-resource-agents: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:20 +0000
Message-ID: <557451.patch.c90629a83180@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/c90629a83180730f32b075fc371baa59bfb14ca5
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344173775
---
 pkgs/by-name/oc/ocf-resource-agents/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/oc/ocf-resource-agents/package.nix b/pkgs/by-name/oc/ocf-resource-agents/package.nix
index 0807b266aafb..f86d1bb1e9d5 100644
--- a/pkgs/by-name/oc/ocf-resource-agents/package.nix
+++ b/pkgs/by-name/oc/ocf-resource-agents/package.nix
@@ -63,6 +63,9 @@ let
         # Needed with GCC 12 but breaks on darwin (with clang) or older gcc
         "-Wno-error=maybe-uninitialized"
       ]
+      ++ [
+        "-Wno-error=discarded-qualifiers"
+      ]
     );
 
     meta = {
