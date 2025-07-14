From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 64tass: init at 1.60.3243
Date: Mon, 14 Jul 2025 21:19:43 +0000
Message-ID: <425210.patch.2e5f32fc6326@nixpkgs.nixlore.dev>
In-Reply-To: <425210@nixpkgs.nixlore.dev>
References: <425210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425210/commits/2e5f32fc6326aab7a5d418edf6d2436fc211f846
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/64/64tass/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/64/64tass/package.nix

diff --git a/pkgs/by-name/64/64tass/package.nix b/pkgs/by-name/64/64tass/package.nix
new file mode 100644
index 000000000000..9179e41cfa65
--- /dev/null
+++ b/pkgs/by-name/64/64tass/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "64tass";
+  version = "1.60.3243";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/tass64/64tass-${finalAttrs.version}-src.zip";
+    hash = "sha256-73/MoQqqM966xtN4D8F85HZSw/gEpcFQ2JiH3k6vI+4=";
+  };
+
+  installFlags = [ "prefix=$(out)" ];
+
+  meta = {
+    homepage = "https://tass64.sourceforge.net/";
+    description = "Multi pass optimizing macro assembler for the 65xx series of processors";
+    license = [
+      lib.licenses.gpl2Plus
+      lib.licenses.lgpl2Only
+      lib.licenses.lgpl21Only
+      lib.licenses.mit
+    ];
+    maintainers = [ lib.maintainers.matthewcroughan ];
+    platforms = lib.platforms.linux;
+  };
+})
