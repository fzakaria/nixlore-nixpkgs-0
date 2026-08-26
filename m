From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sstorytime: 0-unstable-2026-08-12 -> 1.0-beta-unstable-2026-08-20
Date: Wed, 26 Aug 2026 12:55:09 +0000
Message-ID: <556729.patch.6528392a172b@nixpkgs.nixlore.dev>
In-Reply-To: <556729@nixpkgs.nixlore.dev>
References: <556729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556729/commits/6528392a172b80e65bdf4739ab40a4c9feddf285
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracks markburgess/SSTorytime @ a9b34d5 (1.0-beta plus later commits).
https://github.com/markburgess/SSTorytime/compare/9085a82bd2357e914d862879224bc9d807f7e049...a9b34d5197cb0a9fb586bc4722eb8153dffaf044

N4L -u now requires -wipe; incremental upload is unsupported upstream.

Assisted-by: Grok Build (xAI Grok 4.6)
---
 nixos/modules/services/web-apps/sstorytime.nix |  2 +-
 nixos/tests/sstorytime.nix                     |  2 +-
 pkgs/by-name/ss/sstorytime/package.nix         | 12 ++++++------
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-apps/sstorytime.nix b/nixos/modules/services/web-apps/sstorytime.nix
index 0a9184afa13e..ef6f0a5ea9ca 100644
--- a/nixos/modules/services/web-apps/sstorytime.nix
+++ b/nixos/modules/services/web-apps/sstorytime.nix
@@ -164,7 +164,7 @@ in
       description = ''
         Runs tools in a transient unit with the same user, state directory,
         and environment as {option}`systemd.services.sstorytime`.
-        Example: {command}`sstorytime-run N4L -u notes.n4l`.
+        Example: {command}`sstorytime-run N4L -wipe -u notes.n4l`.
       '';
     };
   };
diff --git a/nixos/tests/sstorytime.nix b/nixos/tests/sstorytime.nix
index 7afd6d5bb807..935f2f486def 100644
--- a/nixos/tests/sstorytime.nix
+++ b/nixos/tests/sstorytime.nix
@@ -39,7 +39,7 @@
 
       machine.succeed("ln -s ${package.examples}/share/examples /tmp/examples")
 
-      machine.succeed("sstorytime-run N4L -v -u /tmp/examples/SSTorytime.n4l")
+      machine.succeed("sstorytime-run N4L -v -wipe -u /tmp/examples/SSTorytime.n4l")
 
       output = machine.succeed("sstorytime-run searchN4L -v SSTorytime")
       assert "notes about SSTorytime in N4L" in output, "Failed to search for term in graph."
diff --git a/pkgs/by-name/ss/sstorytime/package.nix b/pkgs/by-name/ss/sstorytime/package.nix
index 1a3a1c91b231..daa8c3639f0e 100644
--- a/pkgs/by-name/ss/sstorytime/package.nix
+++ b/pkgs/by-name/ss/sstorytime/package.nix
@@ -12,15 +12,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "sstorytime";
-  version = "0-unstable-2026-08-12";
+  version = "1.0-beta-unstable-2026-08-20";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "markburgess";
     repo = "SSTorytime";
-    rev = "9085a82bd2357e914d862879224bc9d807f7e049";
-    hash = "sha256-ZA3qN//bkCU+yl7uych8Pz7J4AbtlBwRxqV/d/GkEZg=";
+    rev = "a9b34d5197cb0a9fb586bc4722eb8153dffaf044";
+    hash = "sha256-NYMIxUlx5jf2weTdMxziMhZ7dMxPc5L330wRFzhDmFw=";
   };
 
   vendorHash = "sha256-lei5IG02QYSigHmLArlE7huDFVGoVMkw8DTEQeJWFX0=";
@@ -103,10 +103,10 @@ buildGoModule (finalAttrs: {
       fi
     done
 
-    if "$bin" -u examples/doors.n4l >/dev/null; then
-      echo "ok N4L -u doors.n4l"
+    if "$bin" -wipe -u examples/doors.n4l >/dev/null; then
+      echo "ok N4L -wipe -u doors.n4l"
     else
-      echo "FAIL N4L -u doors.n4l"
+      echo "FAIL N4L -wipe -u doors.n4l"
       failed=1
     fi
 
