From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] config: make `allowBroken` actully allow everything marked as broken
Date: Wed, 24 Jun 2026 08:35:45 +0000
Message-ID: <534854.patch.6aad55b3778d@nixpkgs.nixlore.dev>
In-Reply-To: <534854@nixpkgs.nixlore.dev>
References: <534854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534854/commits/6aad55b3778de35e22f56c2757cb75757f7a3db7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/problems.nix | 6 +-----
 pkgs/top-level/config.nix        | 3 ++-
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index 0f03c393e384..b081b8b21242 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -118,16 +118,12 @@ rec {
         config:
         let
           # TODO: Consider deprecating this or making it generic for all problems
-          allowBroken = config.allowBroken || builtins.getEnv "NIXPKGS_ALLOW_BROKEN" == "1";
-
           allowBrokenPredicate =
             lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2605)
               "config.allowBrokenPredicate is deprecated, use config.problems.handlers.myPackage.broken = \"warn\" for individual packages instead."
               config.allowBrokenPredicate;
         in
-        if allowBroken then
-          attrs: false
-        else if config ? allowBrokenPredicate then
+        if config ? allowBrokenPredicate then
           attrs: attrs ? meta.broken && attrs.meta.broken && !allowBrokenPredicate attrs
         else
           attrs: attrs ? meta.broken && attrs.meta.broken;
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index f2066315efb5..b83d504bf681 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -514,7 +514,8 @@ in
     problems.matchers = [
       {
         kind = "broken";
-        handler = "error";
+        handler =
+          if config.allowBroken || builtins.getEnv "NIXPKGS_ALLOW_BROKEN" == "1" then "ignore" else "error";
       }
       # Be loud and clear about package removals
       {
