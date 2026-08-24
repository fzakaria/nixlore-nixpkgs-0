From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ocamlPackages.monocypher: init at 0.3.0
Date: Mon, 24 Aug 2026 13:35:50 +0000
Message-ID: <556069.patch.996eb6881961@nixpkgs.nixlore.dev>
In-Reply-To: <556069@nixpkgs.nixlore.dev>
References: <556069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556069/commits/996eb68819618c28bb3ee728b5974ce8647ecff9
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/monocypher/default.nix      | 38 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/monocypher/default.nix

diff --git a/pkgs/development/ocaml-modules/monocypher/default.nix b/pkgs/development/ocaml-modules/monocypher/default.nix
new file mode 100644
index 000000000000..0a7c1a4d240b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/monocypher/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromCodeberg,
+  nix-update-script,
+  alcotest,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "monocypher";
+  version = "0.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "eris";
+    repo = "ocaml-monocypher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rUHiYQlopW0Dzz3nZIU0S+DqiLsjTofaItvPPuhfFs4=";
+  };
+
+  doCheck = true;
+  checkInputs = [
+    alcotest
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OCaml bindings to the Monocypher crytographic library";
+    homepage = "https://codeberg.org/eris/ocaml-monocypher/";
+    license = lib.licenses.OR [
+      lib.licenses.bsd2
+      lib.licenses.cc0
+    ];
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 13acda7e4e5e..1b66e5908acb 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1389,6 +1389,8 @@ let
 
         mmap = callPackage ../development/ocaml-modules/mmap { };
 
+        monocypher = callPackage ../development/ocaml-modules/monocypher { };
+
         monolith = callPackage ../development/ocaml-modules/monolith { };
 
         mopsa = callPackage ../development/ocaml-modules/mopsa {
