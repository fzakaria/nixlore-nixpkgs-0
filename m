From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsConfigured: init
Date: Sat, 24 Oct 2026 21:36:40 +0000
Message-ID: <578514.patch.041031ae37c0@nixpkgs.nixlore.dev>
In-Reply-To: <578514@nixpkgs.nixlore.dev>
References: <578514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578514/commits/041031ae37c08403486010e601bfac9e61966e63
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/top-level/variants.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
index f8ec6b34991b..4a627bf1a347 100644
--- a/pkgs/top-level/variants.nix
+++ b/pkgs/top-level/variants.nix
@@ -151,6 +151,11 @@ self: super: {
     ++ overlays;
   };
 
+  pkgsConfigured = nixpkgsFun {
+    config = super.config // {
+      configurePlatformsByDefault = true;
+    };
+  };
   pkgsChecked = nixpkgsFun {
     config = super.config // {
       doCheckByDefault = true;
