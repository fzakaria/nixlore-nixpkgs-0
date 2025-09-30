From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] treewide: undo changes causing rebuilds
Date: Tue, 30 Sep 2025 16:24:13 +0000
Message-ID: <447520.patch.9245d967e86d@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/9245d967e86da14091817e5e8fb7137fed4c4769
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkg-config-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pk/pkg-config-unwrapped/package.nix b/pkgs/by-name/pk/pkg-config-unwrapped/package.nix
index 26b6b7a757f1..7a5ad31463f9 100644
--- a/pkgs/by-name/pk/pkg-config-unwrapped/package.nix
+++ b/pkgs/by-name/pk/pkg-config-unwrapped/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
       rm -f check/check-requires-private check/check-gtk check/missing
     '';
 
-  autoreconfFlags = lib.optional stdenv.hostPlatform.isCygwin "glib";
+  autoreconfFlags = if stdenv.hostPlatform.isCygwin then "glib" else null;
 
   nativeBuildInputs =
     # required for cygwin patch
