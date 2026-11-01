From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openroad: fix liberty float parsing on darwin
Date: Sun, 01 Nov 2026 03:35:38 +0000
Message-ID: <581637.patch.341f9e046dd9@nixpkgs.nixlore.dev>
In-Reply-To: <581637@nixpkgs.nixlore.dev>
References: <581637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581637/commits/341f9e046dd962251aa1723600b9b36519b4660a
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
Not-cherry-picked-because: master has openroad 26Q3, which already includes these OpenSTA fixes
---
 pkgs/by-name/op/openroad/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
index c93e1076f5ed..f01593858448 100644
--- a/pkgs/by-name/op/openroad/package.nix
+++ b/pkgs/by-name/op/openroad/package.nix
@@ -115,6 +115,22 @@ stdenv.mkDerivation (finalAttrs: {
       stripLen = 1;
       extraPrefix = "src/sta/";
     })
+    # Fix that strtof fallback, which rejects every valid float, so no
+    # liberty number parses on darwin.
+    # https://github.com/The-OpenROAD-Project/OpenSTA/commit/48febcf78
+    (fetchpatch {
+      url = "https://github.com/The-OpenROAD-Project/OpenSTA/commit/48febcf78552ffedb97816a556ca2226f4879a48.patch";
+      hash = "sha256-If8imik2+cKPhkmn03cvsfNKyvs3cYn4kkKiyJlvqiA=";
+      stripLen = 1;
+      extraPrefix = "src/sta/";
+    })
+    # https://github.com/The-OpenROAD-Project/OpenSTA/pull/426
+    (fetchpatch {
+      url = "https://github.com/The-OpenROAD-Project/OpenSTA/commit/ee5021dffcc65a9fe22e420ee15655e76362b03a.patch";
+      hash = "sha256-cCjRbD0Ti7NverJebyUojZd5C03GhQgbG+yzIsylU8g=";
+      stripLen = 1;
+      extraPrefix = "src/sta/";
+    })
     # Replace deprecated sprintf with snprintf in Logger::error.
     # macOS Apple SDK 14.4+ marks sprintf as deprecated, breaking -Werror builds.
     # https://github.com/The-OpenROAD-Project/OpenROAD/pull/10127
