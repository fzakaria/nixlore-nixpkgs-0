From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ssh-askpass-zigtk: init at 0.1.0
Date: Fri, 31 Jul 2026 19:38:30 +0000
Message-ID: <547878.patch.38710e07d453@nixpkgs.nixlore.dev>
In-Reply-To: <547878@nixpkgs.nixlore.dev>
References: <547878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547878/commits/38710e07d453babc5d968f8292a820adb9ad3236
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-askpass-zigtk/package.nix | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ss/ssh-askpass-zigtk/package.nix

diff --git a/pkgs/by-name/ss/ssh-askpass-zigtk/package.nix b/pkgs/by-name/ss/ssh-askpass-zigtk/package.nix
new file mode 100644
index 000000000000..6c30d785c8e3
--- /dev/null
+++ b/pkgs/by-name/ss/ssh-askpass-zigtk/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromForgejo,
+  zig,
+  pkg-config,
+  gtk4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ssh-askpass-zigtk";
+  version = "0.1.0";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromForgejo {
+    domain = "tty.fail";
+    owner = "mrus";
+    repo = "ssh-askpass-zigtk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2NoM3TLSTJ4Gf+C+qGvq/Y2q9Va+wmmcM9FE9xeunWE=";
+  };
+
+  nativeBuildInputs = [
+    zig
+    pkg-config
+  ];
+
+  propagatedBuildInputs = [ gtk4 ];
+
+  doCheck = true;
+
+  meta = {
+    description = "ssh-askpass using GTK4 without X11 dependencies and written in Zig";
+    homepage = "https://tty.fail/mrus/ssh-askpass-zigtk";
+    license = lib.licenses.segv;
+    maintainers = with lib.maintainers; [ haansn08 ];
+    platforms = lib.platforms.all;
+    mainProgram = "ssh-askpass-zigtk";
+  };
+})
