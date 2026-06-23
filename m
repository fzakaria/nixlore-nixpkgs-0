From: "Jo-Blade" <bladeur13@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.windtrap: init at 0.1.0
Date: Tue, 23 Jun 2026 12:02:57 +0000
Message-ID: <534563.patch.6f8f130aeb64@nixpkgs.nixlore.dev>
In-Reply-To: <534563@nixpkgs.nixlore.dev>
References: <534563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534563/commits/6f8f130aeb649200b1f07337dce0526d751fd481
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 750c39e15073101fdef465eaa762e7ce441f9809)
---
 .../ocaml-modules/windtrap/default.nix        | 31 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/windtrap/default.nix

diff --git a/pkgs/development/ocaml-modules/windtrap/default.nix b/pkgs/development/ocaml-modules/windtrap/default.nix
new file mode 100644
index 000000000000..f5e1f82e123c
--- /dev/null
+++ b/pkgs/development/ocaml-modules/windtrap/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchurl,
+  buildDunePackage,
+}:
+
+buildDunePackage {
+  pname = "windtrap";
+  version = "0.1.0";
+  minimalOCamlVersion = "5.0";
+
+  src = fetchurl {
+    url = "https://github.com/invariant-hq/windtrap/releases/download/0.1.0/windtrap-0.1.0.tbz";
+    hash = "sha256-IkGylLJO1dVuqLg00pbm+rxdvdkkqJ9RwUsA2mbFCiU=";
+  };
+
+  doCheck = true;
+
+  # this force to skip "collapse_home" tests, because $HOME != getpwuid in the
+  # sandbox
+  preCheck = ''
+    unset HOME
+  '';
+
+  meta = {
+    description = "Unit tests, property-based tests, snapshot tests, and expect tests in a single package with one API.";
+    homepage = "https://ocaml.org/p/windtrap";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.joblade ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 6802e6228f46..a06a161d2c60 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2253,6 +2253,8 @@ let
 
         webmachine = callPackage ../development/ocaml-modules/webmachine { };
 
+        windtrap = callPackage ../development/ocaml-modules/windtrap { };
+
         wtf8 = callPackage ../development/ocaml-modules/wtf8 { };
 
         ### X ###
