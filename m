From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] pkgs/fetchgithub: add tests for overrideAttrs
Date: Mon, 16 Nov 2026 14:53:03 +0000
Message-ID: <589054.patch.2f8e071b2b42@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/2f8e071b2b4208f5414be1ca490abe17fb21f19c
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests by Philip in review. This caught a commit I would've included
that changed finalAttrs behavior. Adding the tests anyways to stop
people in the future from regressing this.

Co-authored-by: Philip Taron <philip.taron@gmail.com>
---
 pkgs/build-support/fetchgithub/tests.nix | 25 ++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/build-support/fetchgithub/tests.nix b/pkgs/build-support/fetchgithub/tests.nix
index 05f87cdf7564..1231eae5479c 100644
--- a/pkgs/build-support/fetchgithub/tests.nix
+++ b/pkgs/build-support/fetchgithub/tests.nix
@@ -135,4 +135,29 @@
     rootDir = "misc/systemd";
     hash = "sha256-UhxHk4SrXYq7ZDMtXLig5SigpbITrVgkpFTmryuvpcM=";
   };
+
+  # `overrideAttrs` on `tag` must reach the fetchzip URL.
+  # The original tag doesn't exist, so this **only** builds if the override is respected.
+  overrideAttrs-tag =
+    testers.invalidateFetcherByDrvHash (args: (fetchFromGitHub args).overrideAttrs { tag = "2.3.15"; })
+      {
+        name = "fetchFromGitHub-overrideAttrs-tag";
+        owner = "NixOS";
+        repo = "nix";
+        tag = "this-tag-does-not-exist";
+        hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
+      };
+
+  # `overrideAttrs` on `rev` must reach the fetchzip URL.
+  # The original rev doesn't exist, so this **only** builds if the override is respected.
+  overrideAttrs-rev =
+    testers.invalidateFetcherByDrvHash
+      (args: (fetchFromGitHub args).overrideAttrs { rev = "9d9dbe6ed05854e03811c361a3380e09183f4f4a"; })
+      {
+        name = "fetchFromGitHub-overrideAttrs-rev";
+        owner = "NixOS";
+        repo = "nix";
+        rev = "0000000000000000000000000000000000000000";
+        hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
+      };
 }
