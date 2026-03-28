From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] gridix: init at 2.0.1
Date: Sat, 28 Mar 2026 00:28:33 +0000
Message-ID: <504260.patch.3fa3f05983ba@nixpkgs.nixlore.dev>
In-Reply-To: <504260@nixpkgs.nixlore.dev>
References: <504260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504260/commits/3fa3f05983ba7eb2f8909ba5e41da51275f59727
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridix/package.nix | 51 ++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/gr/gridix/package.nix

diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
new file mode 100644
index 000000000000..17965181596f
--- /dev/null
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook3,
+  gtk3,
+  openssl,
+  xdotool,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gridix";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "MCB-SMART-BOY";
+    repo = "Gridix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RVOD6PdneFjA/CXsWyRpbx7/oICKXYov5Dm0aimdCTY=";
+  };
+
+  cargoHash = "sha256-VFgLpZHHqcH2mwhoPlBtgNX/5SahLcBXQUWGWnN2Xhs=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    openssl
+    xdotool
+  ];
+
+  meta = {
+    description = "Fast, secure database management tool with Helix/Vim keybindings";
+    longDescription = ''
+      Gridix is a keyboard-driven database management tool supporting SQLite,
+      PostgreSQL, and MySQL. Features include SSH tunneling, SSL/TLS encryption,
+      AES-256-GCM encrypted password storage, 19 built-in themes, and Helix/Vim-style
+      keybindings for efficient navigation and editing.
+    '';
+    homepage = "https://github.com/MCB-SMART-BOY/Gridix";
+    changelog = "https://github.com/MCB-SMART-BOY/Gridix/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mcb-smart-boy ];
+    mainProgram = "gridix";
+    platforms = lib.platforms.linux;
+  };
+})
