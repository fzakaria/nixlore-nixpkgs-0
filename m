From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cudaPackages.tensorrt-samples: Add support for 10.16.1
Date: Wed, 24 Jun 2026 22:44:10 +0000
Message-ID: <535095.patch.236476c9d874@nixpkgs.nixlore.dev>
In-Reply-To: <535095@nixpkgs.nixlore.dev>
References: <535095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535095/commits/236476c9d87430f5e01e3045ef275e7c8d27ed89
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5bb67e892a77f1a4789e9d9a163a28289ba20eb6)
---
 .../cuda-modules/packages/tensorrt-samples/package.nix        | 4 ++++
 .../cuda-modules/packages/tensorrt-samples/passthru.nix       | 1 +
 2 files changed, 5 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
index 174831cb5ff9..f292e0ffc3de 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
@@ -117,6 +117,10 @@ backendStdenv.mkDerivation (finalAttrs: {
         tag = "v10.14";
         hash = "sha256-pWvXpXiUriLDYHqro3HWAmO/9wbGznyUrc9qxq/t0/U=";
       };
+      "10.16.1" = {
+        tag = "v10.16";
+        hash = "sha256-Wm5oOXxAIpIlwiJKhH0WjgUAuTB9H2xFEVpM/sO36qk=";
+      };
     }
   );
 
diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
index a91317465ced..8b2eea89ebd1 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
@@ -27,6 +27,7 @@ in
       else
         lib.getAttr finalAttrs.version {
           "10.14.1" = sample-data_10_14_1;
+          "10.16.1" = sample-data_10_14_1; # Release 10.16 is missing sample data
         }
     );
 
