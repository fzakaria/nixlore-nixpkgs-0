From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sane-backends: fix multipages scan
Date: Fri, 09 Jan 2026 15:46:39 +0000
Message-ID: <478447.patch.6275544d08c7@nixpkgs.nixlore.dev>
In-Reply-To: <478447@nixpkgs.nixlore.dev>
References: <478447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478447/commits/6275544d08c73d8e20f9f39086c22be406d3761f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25307e756c3956e7181acdf0efcb769ad733e8ad)
---
 pkgs/applications/graphics/sane/backends/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
index 361ba67a2678..02dd36e23d7e 100644
--- a/pkgs/applications/graphics/sane/backends/default.nix
+++ b/pkgs/applications/graphics/sane/backends/default.nix
@@ -52,13 +52,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-e7Wjda+CobYatblvVCGkMAO2aWrdSCp7q+qIEGnGDCY=";
   };
 
-  # Fix hangs in tests, hopefully
-  # FIXME: remove in next release
   patches = [
+    # Fix hangs in tests, hopefully
+    # FIXME: remove in next release
     (fetchpatch {
       url = "https://gitlab.com/sane-project/backends/-/commit/8acc267d5f4049d8438456821137ae56e91baea9.patch";
       hash = "sha256-IyupDeH1MPvEBnGaUzBbCu106Gp7zXxlPGFAaiiINQI=";
     })
+    # Fix multipages scanning
+    # https://gitlab.com/sane-project/backends/-/merge_requests/883
+    (fetchpatch {
+      url = "https://gitlab.com/sane-project/backends/-/commit/fbf80b0fc1d262ed40d4b49dd53c14707083ef60.patch";
+      hash = "sha256-9KKTr7p1vCgvGr6hFY83K5gbL7Ilm4Uzc86JIxv+ahI=";
+      revert = true;
+    })
   ];
 
   postPatch = ''
