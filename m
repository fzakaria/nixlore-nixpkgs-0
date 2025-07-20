From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] expose `nestedTypes` on kdl types
Date: Sun, 20 Jul 2025 05:22:03 +0000
Message-ID: <426828.patch.bce823fb47be@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828/commits/bce823fb47be7d1dbd229f39550f450db8ddd7fe
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index b0a6793c11c9..a53b22466a73 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -1089,6 +1089,11 @@ optionalAttrs allowAliases aliases
             descriptionClass = "noun";
 
             inherit (coercedTo kdlUntypedValue (value: { inherit value; }) kdlTypedValue) check merge;
+
+            nestedTypes = {
+              type = nullOr str;
+              scalar = kdlUntypedValue;
+            };
           };
 
           # https://kdl.dev/spec/#name-node
@@ -1137,6 +1142,14 @@ optionalAttrs allowAliases aliases
                   };
                 };
               }).merge;
+
+            nestedTypes = {
+              name = str;
+              type = nullOr str;
+              arguments = uniqFlatListOf kdlValue;
+              properties = uniqFlatAttrsOf kdlValue;
+              children = kdlDocument;
+            };
           };
 
           kdlDocument = lib.mkOptionType {
@@ -1182,6 +1195,8 @@ optionalAttrs allowAliases aliases
               in
               mergeDocument
             );
+
+            nestedTypes.node = kdlNode;
           };
         in
         kdlDocument
