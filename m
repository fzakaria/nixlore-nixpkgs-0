From: "Anthony Wang" <a@unnamed.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.memprof-limits: 0.2.1 -> 0.3.0
Date: Wed, 14 Oct 2026 08:45:00 +0000
Message-ID: <573940.patch.15aabc6e8d56@nixpkgs.nixlore.dev>
In-Reply-To: <573940@nixpkgs.nixlore.dev>
References: <573940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573940/commits/15aabc6e8d56a08f7d2f8dcc94c9b0a251aa1e45
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/memprof-limits/default.nix           | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/memprof-limits/default.nix b/pkgs/development/ocaml-modules/memprof-limits/default.nix
index 2ced27cce3d3..bb737a512243 100644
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
     tag = "v${finalAttrs.version}";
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
