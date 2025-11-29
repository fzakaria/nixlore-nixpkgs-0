From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vte-sixel: init
Date: Sat, 29 Nov 2025 21:55:42 +0000
Message-ID: <466395.patch.6f3ae725e62d@nixpkgs.nixlore.dev>
In-Reply-To: <466395@nixpkgs.nixlore.dev>
References: <466395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466395/commits/6f3ae725e62db4a374888d0ce3dd06a325b83644
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vte-sixel/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/vt/vte-sixel/package.nix

diff --git a/pkgs/by-name/vt/vte-sixel/package.nix b/pkgs/by-name/vt/vte-sixel/package.nix
new file mode 100644
index 000000000000..d46e1a948341
--- /dev/null
+++ b/pkgs/by-name/vt/vte-sixel/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  vte,
+  fetchFromGitHub,
+}:
+
+vte.overrideAttrs (old: {
+  src = fetchFromGitHub {
+    owner = "GNOME";
+    repo = "vte";
+    rev = "f83883d4d3f2cbf73516e073a61d715a5d2aadd2";
+    hash = "sha256-kc9tlqfQDYQTOgtIEJsUsjP9ZTRypDLhck5N6guL4us=";
+  };
+
+  patches = [ ];
+
+  mesonFlags =
+    (lib.filter (
+      flag:
+      # app option needs to be removed:
+      # meson.build:17:0: ERROR: Unknown option: "app".
+      !(lib.hasPrefix "-Dapp=" flag)
+    ) old.mesonFlags)
+    ++ [
+      (lib.mesonBool "sixel" true)
+    ];
+})
