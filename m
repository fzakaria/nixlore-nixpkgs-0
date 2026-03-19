From: "4ever2" <3417013+4ever2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.malfunction: init at 0.7.1
Date: Thu, 19 Mar 2026 00:48:08 +0000
Message-ID: <501182.patch.e9d4ea743611@nixpkgs.nixlore.dev>
In-Reply-To: <501182@nixpkgs.nixlore.dev>
References: <501182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501182/commits/e9d4ea7436118aa2ba3059efeef4c2098c909abf
X-GitHub-Login: 4ever2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/malfunction/default.nix     | 36 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/malfunction/default.nix

diff --git a/pkgs/development/ocaml-modules/malfunction/default.nix b/pkgs/development/ocaml-modules/malfunction/default.nix
new file mode 100644
index 000000000000..a0ea54dfe6ed
--- /dev/null
+++ b/pkgs/development/ocaml-modules/malfunction/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchzip,
+  buildDunePackage,
+  ocaml,
+  findlib,
+  zarith,
+  cppo,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "malfunction";
+  version = "0.7.1";
+
+  src = fetchzip {
+    url = "https://github.com/stedolan/malfunction/archive/refs/tags/v${finalAttrs.version}.tar.gz";
+    hash = "sha256-Cpe5rSBvsr3pqbucGZelutPoI+bcQPFCbdcKsE/HieY=";
+  };
+
+  propagatedBuildInputs = [
+    findlib
+    zarith
+  ];
+  nativeBuildInputs = [
+    cppo
+  ];
+
+  meta = {
+    homepage = "http://github.com/stedolan/malfunction";
+    description = "Malfunction is a high-performance, low-level untyped program representation, designed as a target for compilers of functional programming languages.";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ _4ever2 ];
+    mainProgram = "malfunction";
+    broken = lib.versionAtLeast ocaml.version "5.4";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 46c6dffbfee5..66c9fd20033d 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1185,6 +1185,8 @@ let
           cohttp = cohttp_5_3; # due to cohttp_static_handler pulling in cohttp_5_3
         };
 
+        malfunction = callPackage ../development/ocaml-modules/malfunction { };
+
         mariadb = callPackage ../development/ocaml-modules/mariadb {
           inherit (pkgs) mariadb;
         };
