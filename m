From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mlx-vlm: mark as broken
Date: Tue, 29 Sep 2026 01:46:35 +0000
Message-ID: <568074.patch.9e36a8e42391@nixpkgs.nixlore.dev>
In-Reply-To: <568074@nixpkgs.nixlore.dev>
References: <568074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568074/commits/9e36a8e423914c7dfd5abe48971d305e19263a4b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packaged (old) version of mlx-vlm is not compatible with the current
version of mlx. To unbreak, the package should bump to at least v0.6.15
that is the first release compatible with mlx 0.32.1.
---
 pkgs/development/python-modules/mlx-vlm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mlx-vlm/default.nix b/pkgs/development/python-modules/mlx-vlm/default.nix
index 7c97f38f7267..62375d7a6a56 100644
--- a/pkgs/development/python-modules/mlx-vlm/default.nix
+++ b/pkgs/development/python-modules/mlx-vlm/default.nix
@@ -96,5 +96,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/Blaizzy/mlx-vlm/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
+    broken = true;
   };
 })
