From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantalaimon,pantalaimon-headless: migrate to by-name
Date: Fri, 30 Jan 2026 18:46:24 +0000
Message-ID: <485428.patch.4f8a97923126@nixpkgs.nixlore.dev>
In-Reply-To: <485428@nixpkgs.nixlore.dev>
References: <485428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485428/commits/4f8a97923126cc771b4688a0d0b9af2c67200b22
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pantalaimon-headless/package.nix | 11 +++++++++++
 pkgs/by-name/pa/pantalaimon/package.nix          |  3 ++-
 pkgs/top-level/all-packages.nix                  |  4 ----
 3 files changed, 13 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/pa/pantalaimon-headless/package.nix

diff --git a/pkgs/by-name/pa/pantalaimon-headless/package.nix b/pkgs/by-name/pa/pantalaimon-headless/package.nix
new file mode 100644
index 000000000000..8d59f45f1335
--- /dev/null
+++ b/pkgs/by-name/pa/pantalaimon-headless/package.nix
@@ -0,0 +1,11 @@
+{
+  pantalaimon,
+  ...
+}@args:
+
+pantalaimon.override (
+  {
+    enableDbusUi = false;
+  }
+  // removeAttrs args [ "pantalaimon" ]
+)
diff --git a/pkgs/by-name/pa/pantalaimon/package.nix b/pkgs/by-name/pa/pantalaimon/package.nix
index d4dccd139d94..1ebed7bc878a 100644
--- a/pkgs/by-name/pa/pantalaimon/package.nix
+++ b/pkgs/by-name/pa/pantalaimon/package.nix
@@ -77,7 +77,8 @@ python3Packages.buildPythonApplication rec {
   ];
 
   # darwin has difficulty communicating with server, fails some integration tests
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  # Tests are incompatible with pytest>=8 and Python 3.13
+  doCheck = !stdenv.hostPlatform.isDarwin && python3Packages.pythonOlder "3.13";
 
   postInstall = ''
     installManPage docs/man/*.[1-9]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 412eb9b256dd..647a50c91066 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9822,10 +9822,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  pantalaimon-headless = pantalaimon.override {
-    enableDbusUi = false;
-  };
-
   parsec-bin = callPackage ../applications/misc/parsec/bin.nix { };
 
   pdfpc = callPackage ../applications/misc/pdfpc {
