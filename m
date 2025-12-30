From: "MCB-SMART-BOY" <mcb2720838051@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gridix: init at 2.0.1
Date: Tue, 30 Dec 2025 15:37:40 +0000
Message-ID: <475343.patch.c2cd6f383e56@nixpkgs.nixlore.dev>
In-Reply-To: <475343@nixpkgs.nixlore.dev>
References: <475343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475343/commits/c2cd6f383e56cd126afbb6b514a8a26031cc27ac
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fast, secure, cross-platform database management tool with Helix/Vim keybindings.
Supports SQLite, MySQL, and PostgreSQL.
---
 pkgs/by-name/gr/gridix/package.nix | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/gr/gridix/package.nix

diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
new file mode 100644
index 000000000000..de8191a9606a
--- /dev/null
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  gtk3,
+  xdotool,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "gridix";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "MCB-SMART-BOY";
+    repo = "Gridix";
+    rev = "v${version}";
+    hash = "sha256-RVOD6PdneFjA/CXsWyRpbx7/oICKXYov5Dm0aimdCTY=";
+  };
+
+  cargoHash = "sha256-VFgLpZHHqcH2mwhoPlBtgNX/5SahLcBXQUWGWnN2Xhs=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk3
+    xdotool
+    openssl
+  ];
+
+  meta = {
+    description = "Fast, secure, cross-platform database management tool with Helix/Vim keybindings";
+    homepage = "https://github.com/MCB-SMART-BOY/Gridix";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    mainProgram = "gridix";
+    platforms = lib.platforms.linux;
+  };
+}
