From: "Leonard-Orlando Jonathan Menzel" <leonard-orlando.jonathan.menzel@stud.th-luebeck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] spidermonkey: fix 32bit corss-compiling
Date: Thu, 19 Feb 2026 22:53:44 +0000
Message-ID: <492288.patch.43d5b7029873@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/43d5b70298736750713e6ae2e491aa89f40fa400
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/common.nix |  3 +++
 .../interpreters/spidermonkey/fix-32bit-build.patch   | 11 +++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/interpreters/spidermonkey/fix-32bit-build.patch

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index df1b377cbf60..a8d37f457f3d 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -68,6 +68,9 @@ stdenv.mkDerivation (finalAttrs: {
         url = "https://src.fedoraproject.org/rpms/mozjs140/raw/49492baa47bc1d7b7d5bc738c4c81b4661302f27/f/9aa8b4b051dd539e0fbd5e08040870b3c712a846.patch";
         hash = "sha256-SsyO5g7wlrxE7y2+VTHfmUDamofeZVqge8fv2y0ZhuU=";
       })
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "140" && stdenv.hostPlatform.is32bit) [
+      ./fix-32bit-build.patch
     ];
 
   nativeBuildInputs = [
diff --git a/pkgs/development/interpreters/spidermonkey/fix-32bit-build.patch b/pkgs/development/interpreters/spidermonkey/fix-32bit-build.patch
new file mode 100644
index 000000000000..bea347797807
--- /dev/null
+++ b/pkgs/development/interpreters/spidermonkey/fix-32bit-build.patch
@@ -0,0 +1,11 @@
+--- a/js/src/xsum/xsum.cpp
++++ b/js/src/xsum/xsum.cpp
+@@ -266,7 +266,7 @@
+ 
+   /* At this point, sacc->chunk[u] must be non-zero */
+ 
+-  if (xsum_debug) printf("u: %d, sacc->chunk[u]: %ld", u, sacc->chunk[u]);
++  if (xsum_debug) printf("u: %d, sacc->chunk[u]: %lld", u, sacc->chunk[u]);
+ 
+   /* Carry propagate, starting at the low-order chunks.  Note that the
+      loop limit of u may be increased inside the loop. */
\ No newline at end of file
