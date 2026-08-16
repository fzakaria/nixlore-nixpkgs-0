From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] ocamlPackages.ocplib_stuff: init at 0.4.0
Date: Sun, 16 Aug 2026 07:19:43 +0000
Message-ID: <553241.patch.a5ac99750f03@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241/commits/a5ac99750f0388277a619fe48315df718c0000cf
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocplib_stuff/default.nix    | 35 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ocplib_stuff/default.nix

diff --git a/pkgs/development/ocaml-modules/ocplib_stuff/default.nix b/pkgs/development/ocaml-modules/ocplib_stuff/default.nix
new file mode 100644
index 000000000000..e1e359477a43
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocplib_stuff/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  ppx_expect,
+  ppx_inline_test,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ocplib_stuff";
+  version = "0.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OCamlPro";
+    repo = "ocplib_stuff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eTRdsJttkIthdgGbBEosjgrzES29kgQV2WaIAGCixTo=";
+  };
+
+  propagatedBuildInputs = [
+    ppx_expect
+    ppx_inline_test
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Some basic stuff that is used in some OCP libraries and applications";
+    homepage = "https://github.com/OCamlPro/ocplib_stuff";
+    license = lib.licenses.WITH lib.licenses.lgpl21Only lib.licenses.ocamlLgplLinkingException;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index a5ee7c6e3994..44a0ca0f008f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1563,6 +1563,8 @@ let
 
         ocplib-simplex_0_4 = callPackage ../development/ocaml-modules/ocplib-simplex/0_4.nix { };
 
+        ocplib_stuff = callPackage ../development/ocaml-modules/ocplib_stuff { };
+
         ocsigen-ppx-rpc = callPackage ../development/ocaml-modules/ocsigen-ppx-rpc { };
 
         ocsigen_server = callPackage ../development/ocaml-modules/ocsigen-server { };
