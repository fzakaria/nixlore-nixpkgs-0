From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] lib/modules/dischargeProperties: avoid isBool
Date: Thu, 05 Nov 2026 00:39:15 +0000
Message-ID: <583396.patch.1f00d6da2b97@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/1f00d6da2b97e75e913b0fde9f2bbeeba8ba75af
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 41625ee5cf8b..b09328349d54 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -24,7 +24,6 @@ let
     id
     init
     isAttrs
-    isBool
     isFunction
     oldestSupportedReleaseIsAtLeast
     isList
@@ -1507,8 +1506,10 @@ let
     def:
     if def ? _type then
       if def._type == "if" then
-        if isBool def.condition then
-          if def.condition then dischargeProperties def.content else [ ]
+        if def.condition == true then
+          dischargeProperties def.content
+        else if def.condition == false then
+          [ ]
         else
           throw "‘mkIf’ called with a non-Boolean condition"
       else if def._type == "merge" then
