From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groff-full: init
Date: Tue, 04 Aug 2026 21:34:38 +0000
Message-ID: <549309.patch.e658fa3a9d58@nixpkgs.nixlore.dev>
In-Reply-To: <549309@nixpkgs.nixlore.dev>
References: <549309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549309/commits/e658fa3a9d5830ebb5296fe00fe77b69ee79bf6a
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/groff-full/package.nix | 14 ++++++++++++++
 pkgs/by-name/gr/groff/package.nix      |  1 +
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/gr/groff-full/package.nix

diff --git a/pkgs/by-name/gr/groff-full/package.nix b/pkgs/by-name/gr/groff-full/package.nix
new file mode 100644
index 000000000000..63f6e4a76b01
--- /dev/null
+++ b/pkgs/by-name/gr/groff-full/package.nix
@@ -0,0 +1,14 @@
+{
+  groff,
+}@args:
+
+groff.override (
+  {
+    enableGhostscript = true;
+    enableHtml = true;
+    enableIconv = true;
+    enableLibuchardet = true;
+    enableUrwFonts = true;
+  }
+  // removeAttrs args [ "groff" ]
+)
diff --git a/pkgs/by-name/gr/groff/package.nix b/pkgs/by-name/gr/groff/package.nix
index 8ffbf24bdcf0..d5485e2830ab 100644
--- a/pkgs/by-name/gr/groff/package.nix
+++ b/pkgs/by-name/gr/groff/package.nix
@@ -42,6 +42,7 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "groff";
   version = "1.24.2";
+  __structuredAttrs = true;
 
   src = fetchurl {
     url = "mirror://gnu/groff/groff-${finalAttrs.version}.tar.gz";
