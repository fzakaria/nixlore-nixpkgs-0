From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ocamlPackages.oxenstored: init at 25.3.0
Date: Tue, 16 Dec 2025 04:59:55 +0000
Message-ID: <471250.patch.947098f35703@nixpkgs.nixlore.dev>
In-Reply-To: <471250@nixpkgs.nixlore.dev>
References: <471250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471250/commits/947098f3570396e8197969e4768383c7cb207926
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Rane <rane+git@junkyard.systems>
Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../ocaml-modules/oxenstored/default.nix      | 71 +++++++++++++++++++
 .../ocaml-modules/oxenstored/xen-paths.patch  | 16 +++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 3 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/oxenstored/default.nix
 create mode 100644 pkgs/development/ocaml-modules/oxenstored/xen-paths.patch

diff --git a/pkgs/development/ocaml-modules/oxenstored/default.nix b/pkgs/development/ocaml-modules/oxenstored/default.nix
new file mode 100644
index 000000000000..9c8cdd4e826b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/oxenstored/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  replaceVars,
+  dune-site,
+  fmt,
+  xen,
+  alcotest,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "oxenstored";
+  version = "25.3.0";
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "xapi-project";
+    repo = "oxenstored";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-+JXgVO6m63sPzVTwpq/ztDBx/x/g5vtU1Xbcd+t5ons=";
+  };
+
+  patches = [ (replaceVars ./xen-paths.patch { inherit xen; }) ];
+
+  buildInputs = [
+    dune-site
+    fmt
+    xen
+  ];
+
+  checkInputs = [
+    alcotest
+  ];
+
+  # The xen package builds both plugin_interface_v1 (the xsd_glue library)
+  # and domain_getinfo_v1.cmxs (the plugin) together, ensuring they share
+  # the same .cmi hashes. If we don't use the xen package's interface
+  # and plugin, oxenstored will refuse to dynamically load it, given
+  # the different interface hashes and build environments (make vs dune,
+  # lead to different file hashes), the dynamic load refuses to load the
+  # library from the xen package altogether.
+  # This removes oxenstored's local copy of xsd_glue and instead uses
+  # xen's pre-compiled version found via OCAMLPATH to make sure everything
+  # is consistent and xenstored is built with the same plugin & interface
+  # as the xen package, allowing the plugin to load and interface with
+  # the xen package's libraries.
+  postPatch = ''
+    rm -rf xsd_glue
+  '';
+
+  doCheck = true;
+
+  meta = {
+    description = "OCaml implementation of Xenstore";
+    longDescription = ''
+      Formerly developed in the monolithic Xen repository, `oxenstored` was
+      forked during the development cycle of Xen 4.20 and is now built separately.
+
+      Uses the `xsd_glue` plugin interface from the `xen` package to ensure ABI
+      compatibility with Xen's `domain_getinfo_v1` plugin.
+    '';
+    license = lib.licenses.lgpl21Only;
+    teams = [ lib.teams.xen ];
+    homepage = "https://github.com/xapi-project/oxenstored";
+  };
+})
diff --git a/pkgs/development/ocaml-modules/oxenstored/xen-paths.patch b/pkgs/development/ocaml-modules/oxenstored/xen-paths.patch
new file mode 100644
index 000000000000..05bb3d283f7d
--- /dev/null
+++ b/pkgs/development/ocaml-modules/oxenstored/xen-paths.patch
@@ -0,0 +1,16 @@
+diff --git a/oxenstored/configure.ml b/oxenstored/configure.ml
+index 0b56e90..18069a6 100644
+--- a/oxenstored/configure.ml
++++ b/oxenstored/configure.ml
+@@ -4,9 +4,9 @@
+
+ let xen_log_dir = ref "/var/log/xen/"
+
+-let xen_config_dir = ref "/etc/xen"
++let xen_config_dir = ref "@xen@/etc/xen"
+
+-let libexec = ref "/usr/local/lib/xen"
++let libexec = ref "@xen@/libexec/xen"
+
+ let args =
+   [
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ba3abf469dce..594732130a17 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1717,6 +1717,8 @@ let
 
         owl-base = callPackage ../development/ocaml-modules/owl-base { };
 
+        oxenstored = callPackage ../development/ocaml-modules/oxenstored { };
+
         ### P ###
 
         pacomb = callPackage ../development/ocaml-modules/pacomb { };
