From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xapp-thumbnailers: improve update script to only target versions `x.y.z`
Date: Sat, 07 Feb 2026 00:24:50 +0000
Message-ID: <487805.patch.68abbc2197ad@nixpkgs.nixlore.dev>
In-Reply-To: <487805@nixpkgs.nixlore.dev>
References: <487805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487805/commits/68abbc2197adeafcf9cc8847c4d771660acd2939
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream sometimes releases versions like `master.mint22` or
`master.lmde7`, which we don't want r-ryantm to open update PRs for.

See https://github.com/NixOS/nixpkgs/pull/487553 for an example
where this happened.
---
 pkgs/by-name/xa/xapp-thumbnailers/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xa/xapp-thumbnailers/package.nix b/pkgs/by-name/xa/xapp-thumbnailers/package.nix
index 63b982718e13..3865d9ed5680 100644
--- a/pkgs/by-name/xa/xapp-thumbnailers/package.nix
+++ b/pkgs/by-name/xa/xapp-thumbnailers/package.nix
@@ -109,7 +109,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "XappThumbnailers" ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
 
   meta = {
     description = "Thumbnailers for GTK desktop environments";
