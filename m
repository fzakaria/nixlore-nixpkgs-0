From: "Emiliano Panaro" <dev@ronapa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] revpdf-editor: init at 1.0
Date: Sat, 18 Apr 2026 21:30:42 +0000
Message-ID: <511238.patch.d77b587472e0@nixpkgs.nixlore.dev>
In-Reply-To: <511238@nixpkgs.nixlore.dev>
References: <511238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511238/commits/d77b587472e034c672979ca233e92634680c4295
X-GitHub-Login: e1618033
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revpdf-editor/package.nix | 24 +++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/re/revpdf-editor/package.nix

diff --git a/pkgs/by-name/re/revpdf-editor/package.nix b/pkgs/by-name/re/revpdf-editor/package.nix
new file mode 100644
index 000000000000..bb901b240c25
--- /dev/null
+++ b/pkgs/by-name/re/revpdf-editor/package.nix
@@ -0,0 +1,24 @@
+# /etc/nixos/pkgs/revpdf-editor/default.nix
+{ lib, appimageTools, fetchurl }:
+
+appimageTools.wrapType2 rec {
+  pname   = "revpdf-editor";
+  version = "1.0";
+
+  src = fetchurl {
+    url    = "https://github.com/Pawandeep-prog/revpdf-release/raw/refs/heads/main/linux/revpdf_editor-x86_64.AppImage";
+    sha256 = "sha256-s9po8Ml2guA3e70aTvT/A2wlCTKyB8lkxGOVfFjSh/s=";
+  };
+
+  extraPkgs = pkgs: with pkgs; [
+    libepoxy gtk3 glib gdk-pixbuf libGL
+  ];
+
+  meta = with lib; {
+    description = "PDF editor";
+    homepage    = "https://example.com";
+    license     = licenses.unfree; # o la licenza corretta
+    platforms   = [ "x86_64-linux" ];
+    maintainers = [ maintainers.B1os1618]; # solo se contribuisci a nixpkgs
+  };
+}
