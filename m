From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/64] python3Packages.buildPythonPackage: warn on usage of deprecated unittestFlagsArray
Date: Fri, 09 Oct 2026 10:56:44 +0000
Message-ID: <572090.patch.7bd975651f67@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/7bd975651f676538ef92ce33fd9046ef6ba5b8b3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md               |  4 ++++
 .../interpreters/python/mk-python-derivation.nix   | 14 ++++++++++++++
 2 files changed, 18 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 53e6892783de..388d126e6196 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -162,6 +162,10 @@
 
 - `zerofs` has been updated from `1.x` to `2.x` which is a breaking change. Volumes created by earlier releases are refused at open with a clear error. There is no migration tool; older volumes remain readable and writable by the release that created them.
 
+- `python3Packages.buildPythonPackage` and `python3Packages.buildPythonApplication` now warn in the presence of `unittestFlagsArray`.
+  Please use [`unittestFlags`](#using-unittestcheckhook) instead.
+  If modifying the Nix expression is not feasible, users can remediate the warning by overriding `unittestFlagsArray` with `null` or `[ ]`.
+
 - `keycloak.plugins.keycloak-metrics-spi` has been removed. Keycloak exposes Prometheus metrics natively on its management interface; enable them with the `metrics-enabled` setting (and `event-metrics-user-enabled` for login and event counters). See [Gaining insights with metrics](https://www.keycloak.org/observability/configuration-metrics).
 
 - `alps` has been rewritten upstream, see [upstream repository](https://github.com/migadu/alps) for documentation.
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index c38259c642f1..d934e102fb1c 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -124,6 +124,7 @@ lib.extendMkDerivation {
 
     # Deprecated arguments
     "pytestFlagsArray"
+    "unittestFlagsArray"
   ];
 
   extendDrvArgs =
@@ -509,6 +510,19 @@ lib.extendMkDerivation {
         '';
       }
     )
+    // (
+      let
+        deprecatedFlagNotEmpty =
+          attrs ? unittestFlagsArray && attrs.unittestFlagsArray != null && attrs.unittestFlagsArray != [ ];
+        pos = builtins.unsafeGetAttrPos "unittestFlagsArray" attrs;
+      in
+      {
+        ${if deprecatedFlagNotEmpty then "unittestFlagsArray" else null} = lib.warn ''
+          buildPythonPackage: Deprecated flag unittestFlagsArray found at ${pos.file}:${toString pos.line}
+            Use unittestFlags instead.
+        '';
+      }
+    )
     //
       lib.mapAttrs
         (
