From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] ocamlPackages.ez_api: init at 3.0.0
Date: Sun, 16 Aug 2026 07:19:42 +0000
Message-ID: <553241.patch.b21e07a39601@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241/commits/b21e07a39601f68d9eb6c554f3af2aaf7a2207b5
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ez_api/default.nix          | 38 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ez_api/default.nix

diff --git a/pkgs/development/ocaml-modules/ez_api/default.nix b/pkgs/development/ocaml-modules/ez_api/default.nix
new file mode 100644
index 000000000000..28b1f6992718
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ez_api/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  json-data-encoding,
+  ezjsonm,
+  uuidm,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ez_api";
+  version = "3.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OCamlPro";
+    repo = "ez_api";
+    tag = finalAttrs.version;
+    hash = "sha256-Z/mtgVzwJ118QLF3p6qy5jtYDstX2zUj2AlS+QVugDQ=";
+  };
+
+  propagatedBuildInputs = [
+    json-data-encoding
+    ezjsonm
+    uuidm
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Easily build clients and servers on top of a common REST API, automatically derived from OCaml types";
+    homepage = "https://github.com/OCamlPro/ez_api";
+    license = lib.licenses.WITH lib.licenses.lgpl21Only lib.licenses.ocamlLgplLinkingException;
+    maintainers = with lib.maintainers; [ sempiternal-aurora ];
+    mainProgram = "ezserve";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 81a67ea8a732..a5ee7c6e3994 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -610,6 +610,8 @@ let
 
         extunix = callPackage ../development/ocaml-modules/extunix/default.nix { };
 
+        ez_api = callPackage ../development/ocaml-modules/ez_api { };
+
         ezgzip = callPackage ../development/ocaml-modules/ezgzip { };
 
         ezjsonm = callPackage ../development/ocaml-modules/ezjsonm { };
