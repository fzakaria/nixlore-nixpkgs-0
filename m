From: "Mahmoud Abduljawad" <mahmoud@masaar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] test(prisma): fix test for prisma 7
Date: Tue, 02 Dec 2025 16:17:29 +0000
Message-ID: <467188.patch.575fadc9b1bf@nixpkgs.nixlore.dev>
In-Reply-To: <467188@nixpkgs.nixlore.dev>
References: <467188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467188/commits/575fadc9b1bf736efb60b364b43bb87b372ed69b
X-GitHub-Login: mahmoudajawad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix already broken test, and update for breaking changes of Prisma 7
---
 pkgs/by-name/pr/prisma/test-cli.nix | 33 +++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pr/prisma/test-cli.nix b/pkgs/by-name/pr/prisma/test-cli.nix
index d0449df3fc05..36c6c3de4604 100644
--- a/pkgs/by-name/pr/prisma/test-cli.nix
+++ b/pkgs/by-name/pr/prisma/test-cli.nix
@@ -4,6 +4,7 @@
   prisma,
   prisma-engines,
   sqlite-interactive,
+  openssl,
 }:
 
 let
@@ -15,6 +16,7 @@ runCommand "prisma-cli-tests"
     nativeBuildInputs = [
       prisma
       sqlite-interactive
+      openssl
     ];
     meta.timeout = 60;
   }
@@ -22,6 +24,9 @@ runCommand "prisma-cli-tests"
     mkdir $out
     cd $out
 
+    # Set HOME to a writable directory (Nix sandbox sets it to /homeless-shelter)
+    export HOME=$TMPDIR
+
     if [ "${prismaMajorVersion}" != "${enginesMajorVersion}" ]; then
       echo "prisma in version ${prismaMajorVersion} and prisma-engines in ${enginesMajorVersion}. Major versions must match."
       exit 1
@@ -30,18 +35,32 @@ runCommand "prisma-cli-tests"
     # Ensure CLI runs
     prisma --help > /dev/null
 
-    # Init a new project
-    prisma init > /dev/null
+    # Create project structure manually (prisma init requires network access)
+    mkdir -p prisma node_modules
+
+    # The config file needs to be able to import from 'prisma/config'
+    # so we symlink the prisma package into node_modules
+    ln -s ${prisma}/lib/prisma/packages/cli node_modules/prisma
+
+    cat << 'EOF' > prisma.config.ts
+    import { defineConfig } from 'prisma/config'
+
+    export default defineConfig({
+      schema: 'prisma/schema.prisma',
+      datasource: {
+        url: 'file:prisma/test.db',
+      },
+    })
+    EOF
 
     # Create a simple data model
-    cat << EOF > prisma/schema.prisma
+    cat << 'EOF' > prisma/schema.prisma
     datasource db {
       provider = "sqlite"
-      url      = "file:test.db"
     }
 
-    generator js {
-      provider = "prisma-client-js"
+    generator client {
+      provider = "prisma-client"
     }
 
     model A {
@@ -54,7 +73,7 @@ runCommand "prisma-cli-tests"
     prisma format > /dev/null
 
     # Create the database
-    prisma db push --skip-generate > /dev/null
+    prisma db push > /dev/null
 
     # The database file should exist and be a SQLite database
     sqlite3 prisma/test.db "SELECT id, b FROM A" > /dev/null
