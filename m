From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/modules: deprecate 'mkAliasIfDef'
Date: Fri, 12 Dec 2025 13:46:47 +0000
Message-ID: <470154.patch.6ca8927eb02a@nixpkgs.nixlore.dev>
In-Reply-To: <470154@nixpkgs.nixlore.dev>
References: <470154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470154/commits/6ca8927eb02a89d4df4e4639ca9af6c8e40f0256
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index bb8faf06c9d6..b43454f651a9 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1542,7 +1542,9 @@ let
     in
     mkIf option.isDefined (wrap (mkMerge defsWithPrio));
 
-  mkAliasIfDef = option: mkIf option.isDefined;
+  mkAliasIfDef =
+    lib.warn "Usage of 'mkAliasIfDef' has been deprecated. Use 'mkIf option.isDefined' instead."
+      (option: mkIf option.isDefined);
 
   /**
     Compatibility.
