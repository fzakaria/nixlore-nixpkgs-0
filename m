From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib.systems: Consider gcc.cpu for CPU extension support determination
Date: Sun, 14 Jun 2026 23:39:13 +0000
Message-ID: <531816.patch.2eb0feb7d2bb@nixpkgs.nixlore.dev>
In-Reply-To: <531816@nixpkgs.nixlore.dev>
References: <531816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531816/commits/2eb0feb7d2bb2be68567e684ef565b6bbcd8f0ef
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

POWER targets do not support -march, they use -mcpu instead.
---
 lib/systems/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 53c095711aef..69f355d746ab 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -139,9 +139,14 @@ let
             # assume compatible cpu have all the instructions included
             final.parsed.cpu == platform.parsed.cpu
             ->
-              # if platform has gcc.arch, final must also have and can execute the gcc.arch of platform
+              # if platform has gcc.arch / gcc.cpu, final must also have and can execute the gcc.arch / gcc.cpu of platform
               (
-                platform ? gcc.arch -> final ? gcc.arch && architectures.canExecute final.gcc.arch platform.gcc.arch
+                (
+                  platform ? gcc.arch -> final ? gcc.arch && architectures.canExecute final.gcc.arch platform.gcc.arch
+                )
+                && (
+                  platform ? gcc.cpu -> final ? gcc.cpu && architectures.canExecute final.gcc.cpu platform.gcc.cpu
+                )
               )
           );
 
@@ -418,7 +423,7 @@ let
 
       }
       // mapAttrs (n: v: v final.parsed) inspect.predicates
-      // mapAttrs (n: v: v final.gcc.arch or "default") architectures.predicates
+      // mapAttrs (n: v: v final.gcc.arch or final.gcc.cpu or "default") architectures.predicates
       // args
       // {
         rust = rust // {
