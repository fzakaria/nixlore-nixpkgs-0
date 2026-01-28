From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.setupHook: use replaceVars instead of substituteAllInPlace
Date: Wed, 28 Jan 2026 16:44:57 +0000
Message-ID: <484779.patch.052e8a9c588e@nixpkgs.nixlore.dev>
In-Reply-To: <484779@nixpkgs.nixlore.dev>
References: <484779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484779/commits/052e8a9c588ee90ef4cbc1f922e1d18ecb4f8c97
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/setup-hook.nix           | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/python/setup-hook.nix b/pkgs/development/interpreters/python/setup-hook.nix
index 364048484825..6f1933aaa25d 100644
--- a/pkgs/development/interpreters/python/setup-hook.nix
+++ b/pkgs/development/interpreters/python/setup-hook.nix
@@ -1,19 +1,19 @@
-{ runCommand }:
+{
+  runCommand,
+  replaceVars,
+}:
 
 sitePackages:
 
 let
-  hook = ./setup-hook.sh;
+  hook = replaceVars ./setup-hook.sh {
+    inherit sitePackages;
+  };
 in
 runCommand "python-setup-hook.sh"
   {
     strictDeps = true;
-    env = {
-      inherit sitePackages;
-    };
   }
   ''
-    cp ${hook} hook.sh
-    substituteAllInPlace hook.sh
-    mv hook.sh $out
+    cp ${hook} $out
   ''
