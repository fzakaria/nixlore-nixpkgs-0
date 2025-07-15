From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.stdlib-random: init at 1.2.0
Date: Tue, 15 Jul 2025 04:53:49 +0000
Message-ID: <425293.patch.aaeb5ccfe143@nixpkgs.nixlore.dev>
In-Reply-To: <425293@nixpkgs.nixlore.dev>
References: <425293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425293/commits/aaeb5ccfe143cd60ba60c0d519cc9bbfbccd09d2
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/stdlib-random/default.nix   | 31 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/stdlib-random/default.nix

diff --git a/pkgs/development/ocaml-modules/stdlib-random/default.nix b/pkgs/development/ocaml-modules/stdlib-random/default.nix
new file mode 100644
index 000000000000..7532a979a516
--- /dev/null
+++ b/pkgs/development/ocaml-modules/stdlib-random/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  cppo,
+  version ? "1.2.0",
+}:
+
+buildDunePackage {
+  pname = "stdlib-random";
+  inherit version;
+
+  minimalOCamlVersion = "4.08";
+
+  src = fetchFromGitHub {
+    owner = "ocaml";
+    repo = "stdlib-random";
+    tag = version;
+    hash = "sha256-rtdPQ/zXdywjhjLi60nMe1rks2yLP2TH4xUg5z/Bpjk=";
+  };
+
+  nativeBuildInputs = [ cppo ];
+
+  meta = {
+    license = lib.licenses.lgpl21Only;
+    description = "Compatibility library for Random number generation";
+    homepage = "https://github.com/ocaml/stdlib-random";
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 6a323c16944d..bfa2a0e9a16f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1935,6 +1935,8 @@ let
 
         stdint = callPackage ../development/ocaml-modules/stdint { };
 
+        stdlib-random = callPackage ../development/ocaml-modules/stdlib-random { };
+
         stdlib-shims = callPackage ../development/ocaml-modules/stdlib-shims { };
 
         stdune = callPackage ../development/ocaml-modules/stdune { };
