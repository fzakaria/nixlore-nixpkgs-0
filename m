From: "Leon Schumacher" <leonsch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neo4j_4: abort if NEO4J_HOME isn't set
Date: Thu, 27 Nov 2025 08:42:44 +0000
Message-ID: <465533.patch.f8c1763f4541@nixpkgs.nixlore.dev>
In-Reply-To: <465533@nixpkgs.nixlore.dev>
References: <465533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465533/commits/f8c1763f45415b5bbd301fd2ad8398c6d26f8a1a
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neo4j_4/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neo4j_4/package.nix b/pkgs/by-name/ne/neo4j_4/package.nix
index 651c9e529e64..e6c828db0ec8 100644
--- a/pkgs/by-name/ne/neo4j_4/package.nix
+++ b/pkgs/by-name/ne/neo4j_4/package.nix
@@ -42,13 +42,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
             which
           ]
         } \
-        --set JAVA_HOME ${openjdk11}
+        --set JAVA_HOME ${openjdk11} \
+        --run '
+          if [ ! -v NEO4J_HOME ]; then
+            echo "error: NEO4J_HOME must be set!" >&2
+            exit 1
+          fi'
     done
 
     runHook postInstall
   '';
 
+  env.NEO4J_HOME = "/tmp/neo4j";
+
   nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = [ "NEO4J_HOME" ];
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
