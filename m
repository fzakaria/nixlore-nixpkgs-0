From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dejavu_fontsEnv: use pname and version instead of name also move to by-name
Date: Mon, 26 Jan 2026 18:37:17 +0000
Message-ID: <484111.patch.6a1b6d337441@nixpkgs.nixlore.dev>
In-Reply-To: <484111@nixpkgs.nixlore.dev>
References: <484111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484111/commits/6a1b6d33744196761c092bcf6b5be091b2c49e75
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dejavu_fontsEnv/package.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix             | 6 ------
 2 files changed, 9 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/de/dejavu_fontsEnv/package.nix

diff --git a/pkgs/by-name/de/dejavu_fontsEnv/package.nix b/pkgs/by-name/de/dejavu_fontsEnv/package.nix
new file mode 100644
index 000000000000..2e215d31f691
--- /dev/null
+++ b/pkgs/by-name/de/dejavu_fontsEnv/package.nix
@@ -0,0 +1,9 @@
+{
+  buildEnv,
+  dejavu_fonts,
+}:
+
+buildEnv {
+  inherit (dejavu_fonts) pname version;
+  paths = [ dejavu_fonts.out ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01921036db84..de402854e07a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9721,12 +9721,6 @@ with pkgs;
 
   dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts { });
 
-  # solve collision for nix-env before https://github.com/NixOS/nix/pull/815
-  dejavu_fontsEnv = buildEnv {
-    name = dejavu_fonts.name;
-    paths = [ dejavu_fonts.out ];
-  };
-
   docbook_sgml_dtd_31 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix { };
 
   docbook_sgml_dtd_41 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix { };
