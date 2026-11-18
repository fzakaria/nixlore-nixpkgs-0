From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] catboost: fix updateScript to skip rc tags
Date: Wed, 18 Nov 2026 20:06:55 +0000
Message-ID: <590055.patch.0594ee30c219@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/0594ee30c2190573533d33ce6f0449f899824823
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository has v1.2.10rc0 and v1.2.10rc1 tags that sort after the v1.2.10 release, so gitUpdater took the release candidate as the newest version and the bot proposed 1.2.10rc1. Ignore rc tags. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/ca/catboost/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/catboost/package.nix b/pkgs/by-name/ca/catboost/package.nix
index a562abe4d1dd..ceafba915f60 100644
--- a/pkgs/by-name/ca/catboost/package.nix
+++ b/pkgs/by-name/ca/catboost/package.nix
@@ -117,7 +117,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    ignoredVersions = "rc[0-9]*$";
+  };
 
   meta = {
     description = "High-performance library for gradient boosting on decision trees";
