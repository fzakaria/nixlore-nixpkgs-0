From: "Anthony Wang" <a@unnamed.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.memprof-limits: 0.2.1 -> 0.3.0
Date: Sun, 13 Sep 2026 19:59:03 +0000
Message-ID: <562999.patch.1255244daa55@nixpkgs.nixlore.dev>
In-Reply-To: <562999@nixpkgs.nixlore.dev>
References: <562999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562999/commits/1255244daa55aaba1d0d34d655bb320c69389b69
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/memprof-limits/default.nix           | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/memprof-limits/default.nix b/pkgs/development/ocaml-modules/memprof-limits/default.nix
index 66af6ba1810f..f85dd65235bb 100644
--- a/pkgs/development/ocaml-modules/memprof-limits/default.nix
+++ b/pkgs/development/ocaml-modules/memprof-limits/default.nix
@@ -3,26 +3,30 @@
   buildDunePackage,
   fetchFromGitLab,
   ocaml,
+  cppo,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "memprof-limits";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitLab {
     owner = "gadmm";
     repo = "memprof-limits";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Pmuln5TihPoPZuehZlqPfERif6lf7O+0454kW9y3aKc=";
+    hash = "sha256-k/uB1jDQtE/PkVPU8zg8cpOmlPttTWVpKerQ0HuWfuI=";
   };
 
   minimalOCamlVersion = "4.12";
 
+  nativeBuildInputs = [
+    cppo
+  ];
+
   meta = {
     homepage = "https://ocaml.org/p/memprof-limits/latest";
     description = "Memory limits, allocation limits, and thread cancellation for OCaml";
     license = lib.licenses.lgpl3;
     maintainers = with lib.maintainers; [ alizter ];
-    broken = !(lib.versionOlder ocaml.version "5.0.0");
   };
 })
