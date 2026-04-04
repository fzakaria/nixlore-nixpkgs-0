From: "Maas Lalani" <maas@lalani.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sheets: init at 0.1.0
Date: Sat, 04 Apr 2026 22:34:47 +0000
Message-ID: <506773.patch.4e9180f41db6@nixpkgs.nixlore.dev>
In-Reply-To: <506773@nixpkgs.nixlore.dev>
References: <506773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506773/commits/4e9180f41db6b01590ca5aa25d48d9d1864def7f
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terminal based spreadsheet tool with vim-like keybindings for
navigating, editing, and managing CSV/TSV files in the terminal.

https://github.com/maaslalani/sheets
---
 pkgs/by-name/sh/sheets/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/sh/sheets/package.nix

diff --git a/pkgs/by-name/sh/sheets/package.nix b/pkgs/by-name/sh/sheets/package.nix
new file mode 100644
index 000000000000..c4fb172600fb
--- /dev/null
+++ b/pkgs/by-name/sh/sheets/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sheets";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "maaslalani";
+    repo = "sheets";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-P+Teehs0LE4drbTPBvz3BNKCSKhQVR/QezsHxpWysDY=";
+  };
+
+  vendorHash = "sha256-WWtAt0+W/ewLNuNgrqrgho5emntw3rZL9JTTbNo4GsI=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Terminal based spreadsheet tool";
+    homepage = "https://github.com/maaslalani/sheets";
+    changelog = "https://github.com/maaslalani/sheets/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.maaslalani ];
+    mainProgram = "sheets";
+  };
+})
