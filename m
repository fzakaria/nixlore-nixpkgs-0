From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] {packages-info, ci/eval}: strip upgradeGroup from meta
Date: Fri, 09 Oct 2026 16:57:00 +0000
Message-ID: <572185.patch.4d0e086e7a71@nixpkgs.nixlore.dev>
In-Reply-To: <572185@nixpkgs.nixlore.dev>
References: <572185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572185/commits/4d0e086e7a711f1d3afb4fa3032e98cefbef4d76
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/outpaths.nix             | 4 ++++
 pkgs/top-level/packages-info.nix | 3 ++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
index 512290ce450a..2a5bb72500ef 100755
--- a/ci/eval/outpaths.nix
+++ b/ci/eval/outpaths.nix
@@ -99,10 +99,14 @@ let
 
   # release-lib leaves recurseForDerivations as empty attrmaps;
   # that would break nix-env and we also need to recurse everywhere.
+  #
+  # upgradeGroup contains a nix function, which cannot be serialized
   tweak = lib.mapAttrs (
     name: val:
     if name == "recurseForDerivations" then
       true
+    else if lib.isDerivation val then
+      val // { meta = lib.removeAttrs val.meta [ "upgradeGroup" ]; }
     else if lib.isAttrs val && val.type or null != "derivation" then
       recurseIntoAttrs (tweak val)
     else
diff --git a/pkgs/top-level/packages-info.nix b/pkgs/top-level/packages-info.nix
index 04f5f42cdfaa..58124f4c20a7 100644
--- a/pkgs/top-level/packages-info.nix
+++ b/pkgs/top-level/packages-info.nix
@@ -17,11 +17,12 @@ let
               name = lib.showAttrPath path;
               value = {
                 inherit (value)
-                  meta
                   name
                   outputName
                   system
                   ;
+                # upgradeGroup contains a function which can't be serialized to JSON
+                meta = lib.removeAttrs value.meta [ "upgradeGroup" ];
                 ${if value ? "outputs" then "outputs" else null} = lib.listToAttrs (
                   lib.map (x: {
                     name = x;
