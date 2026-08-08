From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] kdePackages.karchive: add darwin support
Date: Sat, 08 Aug 2026 20:22:22 +0000
Message-ID: <550592.patch.a1146ec78d27@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592/commits/a1146ec78d27938f704a28ff0c1de607a0fcc7dc
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/karchive/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/frameworks/karchive/default.nix b/pkgs/kde/frameworks/karchive/default.nix
index d9d15c9592a8..140399b17715 100644
--- a/pkgs/kde/frameworks/karchive/default.nix
+++ b/pkgs/kde/frameworks/karchive/default.nix
@@ -3,6 +3,7 @@
   qttools,
   pkg-config,
   xz,
+  bzip2,
 }:
 mkKdeDerivation {
   pname = "karchive";
@@ -11,5 +12,10 @@ mkKdeDerivation {
     qttools
     pkg-config
   ];
-  extraBuildInputs = [ xz ];
+  extraBuildInputs = [
+    xz
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    bzip2
+  ];
 }
