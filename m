From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.mkDerivation: fix meta when custom meta is set
Date: Sat, 08 Aug 2026 22:10:12 +0000
Message-ID: <550620.patch.8adf0e4f23a9@nixpkgs.nixlore.dev>
In-Reply-To: <550620@nixpkgs.nixlore.dev>
References: <550620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550620/commits/8adf0e4f23a932b508bab6e3cbf7e2f23cf193f0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
index a4a3017a209d..9c8f76d9cea6 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
@@ -122,7 +122,10 @@ lib.makeOverridable (
       installPhase = "includesPhase";
       dontBuild = true;
     }
-    // (removeAttrs attrs [ "env" ])
+    // (removeAttrs attrs [
+      "env"
+      "meta"
+    ])
     // {
       patches =
         (lib.optionals (attrs.autoPickPatches or true) (
