From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] initial `getSubOptions`
Date: Fri, 09 Oct 2026 09:19:29 +0000
Message-ID: <572067.patch.838c0b82ad3c@nixpkgs.nixlore.dev>
In-Reply-To: <572067@nixpkgs.nixlore.dev>
References: <572067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572067/commits/838c0b82ad3c6574758e471a786036de6346a20f
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types/record.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/types/record.nix b/lib/types/record.nix
index 63cdd8212c8b..87f4d3b1554d 100644
--- a/lib/types/record.nix
+++ b/lib/types/record.nix
@@ -103,7 +103,10 @@ let
       nestedTypes = lib.optionalAttrs (freeformType != null) {
         inherit freeformType;
       };
-      # TODO: getSubOptions for documentation purposes, etc
+      # TODO: include `_freeformOptions`
+      getSubOptions = prefix: lib.mapAttrs (name: field:
+        mergeDefinitions (prefix ++ [ name ]) field.type [ ]
+      ) checkedFields;
     };
 
 in
