From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/modules: remove silent failure of 'mkAliasIfDef'
Date: Fri, 12 Dec 2025 13:46:45 +0000
Message-ID: <470154.patch.2916db79f392@nixpkgs.nixlore.dev>
In-Reply-To: <470154@nixpkgs.nixlore.dev>
References: <470154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470154/commits/2916db79f3920b750c1835753ff8e49785e15d92
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index e545f9c9707d..f52469c9873d 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1542,7 +1542,7 @@ let
     in
     mkAliasIfDef option (wrap (mkMerge defsWithPrio));
 
-  mkAliasIfDef = option: mkIf (isOption option && option.isDefined);
+  mkAliasIfDef = option: mkIf option.isDefined;
 
   /**
     Compatibility.
