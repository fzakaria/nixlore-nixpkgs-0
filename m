From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules: rendered submodule docs include class
Date: Thu, 24 Jul 2025 12:58:10 +0000
Message-ID: <428037.patch.064abf7f0308@nixpkgs.nixlore.dev>
In-Reply-To: <428037@nixpkgs.nixlore.dev>
References: <428037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428037/commits/064abf7f0308ca23fef941966c00eebcafa4d5a6
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index dcb536c4723b..74a2fc51cc93 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -56,6 +56,7 @@ let
     escapeNixString
     hasInfix
     isStringLike
+    optionalString
     ;
   inherit (lib.trivial)
     boolToString
@@ -1228,7 +1229,8 @@ let
               let
                 docsEval = base.extendModules { modules = [ noCheckForDocsModule ]; };
               in
-              docsEval._module.freeformType.description or name;
+              docsEval._module.freeformType.description
+                or (name + optionalString (class != null) " of class `${class}`");
           check = x: isAttrs x || isFunction x || path.check x;
           merge =
             loc: defs:
