From: "NovaViper" <coder.nova99@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plasma-panel-colorizer: ensure gdbus works as a fallback
Date: Mon, 15 Jun 2026 00:44:58 +0000
Message-ID: <531830.patch.388430c8ea12@nixpkgs.nixlore.dev>
In-Reply-To: <531830@nixpkgs.nixlore.dev>
References: <531830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531830/commits/388430c8ea121968d43d1db0785b3a1692e97add
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Heitor Augusto <IAm.HeitorALN@proton.me>
---
 pkgs/by-name/pl/plasma-panel-colorizer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
index 58cb8904f6f4..b0eae629e00a 100644
--- a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
+++ b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.plasma-desktop
   ];
 
+  propagatedUserEnvPkgs = [ glib ];
+
   strictDeps = true;
 
   cmakeFlags = [
