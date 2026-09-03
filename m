From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] rosec-gnome-keyring: mark as broken
Date: Thu, 03 Sep 2026 10:54:58 +0000
Message-ID: <559492.patch.8941d2a3b21b@nixpkgs.nixlore.dev>
In-Reply-To: <559492@nixpkgs.nixlore.dev>
References: <559492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559492/commits/8941d2a3b21b68e5e7d6c31d553a7341c0467cb0
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rosecd can not load providers from the nix store currently, so the package
cannot be used; waiting on upstream changes.
---
 pkgs/by-name/ro/rosec-gnome-keyring/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ro/rosec-gnome-keyring/package.nix b/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
index f932d7d10d6f..ebf600cf7771 100644
--- a/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
+++ b/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
@@ -27,5 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mikilio ];
     platforms = lib.platforms.wasi;
+    # rosecd can not load providers from the nix store currently; waiting
+    # on upstream changes.
+    broken = true;
   };
 })
