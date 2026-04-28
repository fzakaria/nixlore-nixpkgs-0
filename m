From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lib.systems.parse: check if cpus are equal first
Date: Tue, 28 Apr 2026 18:13:11 +0000
Message-ID: <514493.patch.acd5585a3ba8@nixpkgs.nixlore.dev>
In-Reply-To: <514493@nixpkgs.nixlore.dev>
References: <514493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514493/commits/acd5585a3ba8481395f5897ba6060af176ef7539
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than doing this last, we do it first. Saves a little time if
we're comparing to an identical platform
---
 lib/systems/parse.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 3f636442ee9d..98db2595235f 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -444,7 +444,8 @@ rec {
   isCompatible =
     with cpuTypes;
     a: b:
-    any id [
+    b == a
+    || any id [
       # x86
       (b == i386 && isCompatible a i486)
       (b == i486 && isCompatible a i586)
@@ -482,9 +483,6 @@ rec {
 
       # SPARC
       (b == sparc && isCompatible a sparc64)
-
-      # identity
-      (b == a)
     ];
 
   ################################################################################
