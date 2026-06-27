From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.sources.cleanSourceFilter: partially apply checks
Date: Sat, 27 Jun 2026 21:55:29 +0000
Message-ID: <536129.patch.f2b8637f7917@nixpkgs.nixlore.dev>
In-Reply-To: <536129@nixpkgs.nixlore.dev>
References: <536129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536129/commits/f2b8637f7917f8f85f3981c241b6c2a3c2cf61be
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index e05ba2f5546d..fe2d06bd7318 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -50,6 +50,12 @@ let
     : 2\. Function argument
   */
   cleanSourceFilter =
+    let
+      hasEmacsBackupFileSuffix = hasSuffix "~";
+      hasObjectSuffix = hasSuffix ".o";
+      hasSharedObjectSuffix = hasSuffix ".so";
+      hasResultPrefix = hasPrefix "result";
+    in
     name: type:
     let
       baseName = baseNameOf name;
@@ -71,17 +77,15 @@ let
       )
       ||
         # Filter out editor backup / swap files.
-        hasSuffix "~" baseName
+        hasEmacsBackupFileSuffix baseName
       || match "^\\.sw[a-z]$" baseName != null
       || match "^\\..*\\.sw[a-z]$" baseName != null
-      ||
-
-        # Filter out generates files.
-        hasSuffix ".o" baseName
-      || hasSuffix ".so" baseName
+      # Filter out generated files.
+      || hasObjectSuffix baseName
+      || hasSharedObjectSuffix baseName
       ||
         # Filter out nix-build result symlinks
-        (type == "symlink" && hasPrefix "result" baseName)
+        (type == "symlink" && hasResultPrefix baseName)
       ||
         # Filter out sockets and other types of files we can't have in the store.
         (type == "unknown")
