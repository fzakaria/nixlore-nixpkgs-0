From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] u-root: version-regex for updates
Date: Wed, 12 Aug 2026 05:32:50 +0000
Message-ID: <551743.patch.e666657ae2ac@nixpkgs.nixlore.dev>
In-Reply-To: <551743@nixpkgs.nixlore.dev>
References: <551743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551743/commits/e666657ae2ac93fb83728c4544f2771a6b3726ea
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/u-/u-root/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/u-/u-root/package.nix b/pkgs/by-name/u-/u-root/package.nix
index 2033398e6245..a4ec289de4b2 100644
--- a/pkgs/by-name/u-/u-root/package.nix
+++ b/pkgs/by-name/u-/u-root/package.nix
@@ -54,7 +54,11 @@ buildGoModule (finalAttrs: {
       };
       allowImportFromDerivation = true;
     };
-    updateScript = nix-update-script { };
+    # Upstream carries legacy tags v1.0.0 up to v7.0.0 pointing at ancient commits.
+    # Restrict to the v0.x.y.
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=^v(0\\.\\d+\\.\\d+)$" ];
+    };
     tests.u-root-cmds = u-root-cmds;
   };
 
