From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.mybuild: init at 7
Date: Tue, 28 Jul 2026 15:06:12 +0000
Message-ID: <546715.patch.3df19157183f@nixpkgs.nixlore.dev>
In-Reply-To: <546715@nixpkgs.nixlore.dev>
References: <546715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546715/commits/3df19157183f7b8496e00df45f23a8febce2d9f8
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mybuild/default.nix         | 25 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/mybuild/default.nix

diff --git a/pkgs/development/ocaml-modules/mybuild/default.nix b/pkgs/development/ocaml-modules/mybuild/default.nix
new file mode 100644
index 000000000000..8a639750b133
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mybuild/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "mybuild";
+  version = "7";
+
+  src = fetchFromGitHub {
+    owner = "ygrek";
+    repo = "mybuild";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-3NBu+8orypL7I8PBU7trI5DA4kbtg8wA/qzyCLUUWYM=";
+  };
+
+  meta = {
+    description = "Small library and utility to generate version from VCS (git)";
+    homepage = "https://github.com/ygrek/mybuild";
+    license = lib.licenses.unlicense;
+    maintainers = [ lib.maintainers.niols ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b3a6bb23f72c..d59e87883aa4 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1437,6 +1437,8 @@ let
 
         mustache = callPackage ../development/ocaml-modules/mustache { };
 
+        mybuild = callPackage ../development/ocaml-modules/mybuild { };
+
         ### N ###
 
         name_matcher_parser = callPackage ../development/ocaml-modules/name_matcher_parser { };
