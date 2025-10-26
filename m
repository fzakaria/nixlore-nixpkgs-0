From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/34] nixos/network-interfaces-scripted: concatLists map -> concatMap
Date: Sun, 26 Oct 2025 11:13:08 +0000
Message-ID: <455788.patch.9cd7dc591028@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/9cd7dc5910286142fdf58a6b04794c47b7ff6837
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces-scripted.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 9e6529e487b4..6be9c5986aed 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -333,7 +333,7 @@ let
           n: v:
           nameValuePair "${n}-netdev" (
             let
-              deps = concatLists (map deviceDependency v.interfaces);
+              deps = concatMap deviceDependency v.interfaces;
             in
             {
               description = "Bridge Interface ${n}";
@@ -432,8 +432,8 @@ let
           n: v:
           nameValuePair "${n}-netdev" (
             let
-              deps = concatLists (
-                map deviceDependency (attrNames (filterAttrs (_: config: config.type != "internal") v.interfaces))
+              deps = concatMap deviceDependency (
+                attrNames (filterAttrs (_: config: config.type != "internal") v.interfaces)
               );
               internalConfigs = map (i: "network-addresses-${i}.service") (
                 attrNames (filterAttrs (_: config: config.type == "internal") v.interfaces)
@@ -511,7 +511,7 @@ let
           n: v:
           nameValuePair "${n}-netdev" (
             let
-              deps = concatLists (map deviceDependency v.interfaces);
+              deps = concatMap deviceDependency v.interfaces;
             in
             {
               description = "Bond Interface ${n}";
