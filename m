From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] config.silenceAliasWarnings: add nixpkgs config option to silence warnings from aliases
Date: Thu, 02 Apr 2026 17:06:04 +0000
Message-ID: <506065.patch.681d476e2fb0@nixpkgs.nixlore.dev>
In-Reply-To: <506065@nixpkgs.nixlore.dev>
References: <506065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506065/commits/681d476e2fb09b508ad6b4822fa711593e45eefc
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

solves problem described in and thus resolves #493853
---
 pkgs/top-level/aliases.nix |  4 +++-
 pkgs/top-level/config.nix  | 11 +++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 616a7fb71c05..f5ae461446ba 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -223,7 +223,9 @@ let
 
   warnAlias =
     msg: v:
-    if lib.isDerivation v then
+    if super.config.silenceAliasWarnings then
+      v
+    else if lib.isDerivation v then
       lib.warnOnInstantiate msg v
     else if lib.isAttrs v then
       lib.mapAttrs (_: lib.warn msg) v
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index fc96145da851..87be56756557 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -221,6 +221,17 @@ let
       '';
     };
 
+    silenceAliasWarnings = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Silence warnings for aliases such as:
+        > warning: 'foo' has been renamed to/replaced by 'foo2'
+
+        Enabling this will remove all warnings made with `warnAlias` in `pkgs/top-level/aliases.nix`.
+      '';
+    };
+
     allowUnfree = mkOption {
       type = types.bool;
       default = false;
