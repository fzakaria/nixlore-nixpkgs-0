From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] ocamlPackages.autofonce: init at 0.9-unstable-2026-06-25
Date: Sun, 16 Aug 2026 07:19:52 +0000
Message-ID: <553241.patch.1c4e6851bfe8@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241/commits/1c4e6851bfe8aa64a51a5ed359821ec78f2a2d39
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/autofonce/default.nix       | 65 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/autofonce/default.nix

diff --git a/pkgs/development/ocaml-modules/autofonce/default.nix b/pkgs/development/ocaml-modules/autofonce/default.nix
new file mode 100644
index 000000000000..8b1661c9016a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/autofonce/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  ppx_expect,
+  ppx_inline_test,
+  ocplib_stuff,
+  ez_file,
+  ez_cmdliner,
+  ansiterminal,
+  crunch,
+  toml,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "autofonce";
+  version = "0.9-unstable-2026-06-25";
+
+  minimalOCamlVersion = "4.10";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OCamlPro";
+    repo = "autofonce";
+    rev = "36c577b642ba5355e5a448ccef62a973fadd1eb6";
+    hash = "sha256-mdnPBFN57aYglcIKHlYEwzBLh97yJVIrzS0JJTIC0lI=";
+  };
+
+  nativeBuildInputs = [
+    crunch
+  ];
+
+  propagatedBuildInputs = [
+    ppx_expect
+    ppx_inline_test
+    ocplib_stuff
+    ez_file
+    ez_cmdliner
+    ansiterminal
+    toml
+  ];
+
+  dunePackages = [
+    "autofonce"
+    "autofonce_core"
+    "autofonce_lib"
+    "autofonce_m4"
+    "autofonce_share"
+    "autofonce_patch"
+    "autofonce_config"
+    "autofonce_misc"
+    "ez_win32"
+    "ez_call"
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Modern runner for GNU Autoconf testsuites in m4";
+    homepage = "https://ocamlpro.github.io/autofonce/sphinx/";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+    mainProgram = "autofonce";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index df2b1ba2bcfa..04ade6b44b98 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -94,6 +94,8 @@ let
           inherit (pkgs) augeas;
         };
 
+        autofonce = callPackage ../development/ocaml-modules/autofonce { };
+
         awa = callPackage ../development/ocaml-modules/awa { };
 
         awa-mirage = callPackage ../development/ocaml-modules/awa/mirage.nix { };
