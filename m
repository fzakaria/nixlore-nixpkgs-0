From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.akonadi: backport patch recommended by upstream
Date: Fri, 15 Aug 2025 05:06:15 +0000
Message-ID: <433894.patch.a486fcd75047@nixpkgs.nixlore.dev>
In-Reply-To: <433894@nixpkgs.nixlore.dev>
References: <433894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433894/commits/a486fcd75047c54ca2ebeb64210010cf91cb3dee
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/akonadi/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
index 1b84ee1212f0..8e4023cc5ff6 100644
--- a/pkgs/kde/gear/akonadi/default.nix
+++ b/pkgs/kde/gear/akonadi/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   mkKdeDerivation,
+  fetchpatch,
   qttools,
   accounts-qt,
   kaccounts-integration,
@@ -24,6 +25,13 @@ mkKdeDerivation {
   patches = [
     # Always regenerate MySQL config, as the store paths don't have accurate timestamps
     ./ignore-mysql-config-timestamp.patch
+
+    # Backport fix for Merkuro account settings not opening
+    # FIXME: remove in next update
+    (fetchpatch {
+      url = "https://invent.kde.org/pim/akonadi/-/commit/8a2dfd13b3c4730636a962121368d49c57f79273.patch";
+      hash = "sha256-r3jQUxbKvZbpKWg6SUQTyFpos7aLC5cNoByl22vpaR8=";
+    })
   ];
 
   extraCmakeFlags = [
