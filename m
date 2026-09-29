From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lebiniou-data: init at 3.67.0
Date: Tue, 29 Sep 2026 12:40:38 +0000
Message-ID: <568240.patch.4b397fe9ede0@nixpkgs.nixlore.dev>
In-Reply-To: <568240@nixpkgs.nixlore.dev>
References: <568240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568240/commits/4b397fe9ede0b792077e3fa0906fa47d4c9389e2
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/le/lebiniou-data/package.nix | 36 +++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/le/lebiniou-data/package.nix

diff --git a/pkgs/by-name/le/lebiniou-data/package.nix b/pkgs/by-name/le/lebiniou-data/package.nix
new file mode 100644
index 000000000000..c18b49956a59
--- /dev/null
+++ b/pkgs/by-name/le/lebiniou-data/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lebiniou-data";
+  version = "3.67.0";
+
+  src = fetchFromGitLab {
+    owner = "lebiniou";
+    repo = "lebiniou-data";
+    tag = "version-${finalAttrs.version}";
+    hash = "sha256-ZReih+axmTcahkPEzmSPdONiGQKh3KrF6GRLNoXv/M0=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  meta = {
+    description = "Images, colormaps, sequences and web interface for Le Biniou";
+    homepage = "https://biniou.lenain.info/";
+    license = with lib.licenses; [
+      gpl2Plus
+      cc0
+      cc-by-40
+      cc-by-sa-40
+    ];
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
+    platforms = lib.platforms.all;
+  };
+})
