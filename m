From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] ocamlPackages.ez_cmdliner: init at 0.5.0
Date: Sun, 16 Aug 2026 07:19:48 +0000
Message-ID: <553241.patch.003a35a222f3@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241/commits/003a35a222f3564a65c1ec5d5ba6666a051c24a3
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ez_cmdliner/default.nix     | 40 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  1 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ez_cmdliner/default.nix

diff --git a/pkgs/development/ocaml-modules/ez_cmdliner/default.nix b/pkgs/development/ocaml-modules/ez_cmdliner/default.nix
new file mode 100644
index 000000000000..a0c41667ec6d
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ez_cmdliner/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  ocplib_stuff,
+  ez_subst,
+  cmdliner,
+  ppx_inline_test,
+  ppx_expect,
+}:
+buildDunePackage (finalAttrs: {
+  pname = "ez_cmdliner";
+  version = "0.5.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OCamlPro";
+    repo = "ez_cmdliner";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YZJLFoPlbGmbizapkrAofbrRRnUI4axW9fTwDpVv27U=";
+  };
+
+  propagatedBuildInputs = [
+    ocplib_stuff
+    ez_subst
+    cmdliner
+    ppx_inline_test
+    ppx_expect
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Easy Cmdliner";
+    homepage = "https://github.com/OCamlPro/ez_cmdliner";
+    license = lib.licenses.WITH lib.licenses.lgpl21Only lib.licenses.ocamlLgplLinkingException;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index fc06363be349..1ea9b09b48bd 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -611,6 +611,7 @@ let
         extunix = callPackage ../development/ocaml-modules/extunix/default.nix { };
 
         ez_api = callPackage ../development/ocaml-modules/ez_api { };
+        ez_cmdliner = callPackage ../development/ocaml-modules/ez_cmdliner { };
         ez_subst = callPackage ../development/ocaml-modules/ez_subst { };
 
         ezgzip = callPackage ../development/ocaml-modules/ezgzip { };
