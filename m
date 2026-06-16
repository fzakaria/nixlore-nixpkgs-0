From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {pkgs,nixos}/README: document commit convention for drop
Date: Tue, 16 Jun 2026 22:50:57 +0000
Message-ID: <532485.patch.878cfa8d4be9@nixpkgs.nixlore.dev>
In-Reply-To: <532485@nixpkgs.nixlore.dev>
References: <532485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532485/commits/878cfa8d4be9e8b23e49d03bf24c6ebfb64324a6
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/README.md | 5 ++++-
 pkgs/README.md  | 5 +++--
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/README.md b/nixos/README.md
index 2d166c0c18b0..8bf0ea5e1c50 100644
--- a/nixos/README.md
+++ b/nixos/README.md
@@ -15,7 +15,7 @@ And do `sudo nixos-rebuild test -I nixpkgs=<path to your local nixpkgs folder> -
 - Format the commit messages in the following way:
 
   ```
-  nixos/(module): (init module | add setting | refactor | etc)
+  nixos/(module): (init module | drop | add setting | refactor | `your message`)
 
   (Motivation for change. Link to release notes. Additional information.)
   ```
@@ -28,6 +28,9 @@ And do `sudo nixos-rebuild test -I nixpkgs=<path to your local nixpkgs folder> -
   * nixos/nginx: refactor config generation
 
     The old config generation system used impure shell scripts and could break in specific circumstances (see #1234).
+  * nixos/matrix: drop
+
+    Unmaintained upstream since 2022, package fails to build with gcc 15
 
 ## Reviewing contributions
 
diff --git a/pkgs/README.md b/pkgs/README.md
index 5578e8df3a96..2de10de358eb 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -175,7 +175,7 @@ To add a package to Nixpkgs:
 - Format the commit messages in the following way:
 
   ```
-  (pkg-name): (from -> to | init at version | refactor | etc)
+  (pkg-name): (from -> to | init at `version` | drop | refactor | `your message`)
 
   (Motivation for change. Link to release notes. Additional information.)
   ```
@@ -183,6 +183,7 @@ To add a package to Nixpkgs:
   Examples:
 
   * nginx: init at 2.0.1
+  * hello: drop
   * firefox: 54.0.1 -> 55.0
 
     https://www.mozilla.org/en-US/firefox/55.0/releasenotes/
@@ -715,7 +716,7 @@ We use jbidwatcher as an example for a discontinued project here.
     Example commit message:
 
     ```
-    jbidwatcher: remove
+    jbidwatcher: drop
 
     project was discontinued in march 2021. the program does not work anymore because ebay changed the login.
 
