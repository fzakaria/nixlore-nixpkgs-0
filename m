From: "your-name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gridix: init at 7.2.0
Date: Wed, 15 Apr 2026 13:17:00 +0000
Message-ID: <510299.patch.d70dc6c3f2ba@nixpkgs.nixlore.dev>
In-Reply-To: <510299@nixpkgs.nixlore.dev>
References: <510299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510299/commits/d70dc6c3f2ba4a00aa3a2b787a0f3cc187d9f701
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridix/package.nix | 57 ++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/gr/gridix/package.nix

diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
new file mode 100644
index 000000000000..8ae82b860ed8
--- /dev/null
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -0,0 +1,57 @@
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
+  __structuredAttrs = true;
+
+  pname = "gridix";
+  version = "6.1.0";
+
+  src = fetchFromGitHub {
+    owner = "MCB-SMART-BOY";
+    repo = "Gridix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IsnKK+drjOfO2eg2Nlir73n9t68FDU2Csz4cAyjMtOI=";
+  };
+
+  cargoHash = "sha256-w/zboD6N7zSX7McBCmDoyntJQ6cKjw2bNstxWXKQrAw=";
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
+  preCheck = ''
+    export RUST_TEST_THREADS=1
+  '';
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
+    maintainers = with lib.maintainers; [ mcbsmartboy ];
+    mainProgram = "gridix";
+    platforms = lib.platforms.linux;
+  };
+})
