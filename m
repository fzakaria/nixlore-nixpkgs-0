From: "FelixLusseau" <felix.lusseau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dcv: init at 0.3.1
Date: Sun, 01 Feb 2026 11:47:58 +0000
Message-ID: <485907.patch.795549f13f4e@nixpkgs.nixlore.dev>
In-Reply-To: <485907@nixpkgs.nixlore.dev>
References: <485907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485907/commits/795549f13f4e9db1964161c027463d407631d235
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0706b85cf06c3734d9ab45a379b164093bd93c00)
---
 pkgs/by-name/dc/dcv/package.nix | 43 +++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/dc/dcv/package.nix

diff --git a/pkgs/by-name/dc/dcv/package.nix b/pkgs/by-name/dc/dcv/package.nix
new file mode 100644
index 000000000000..7e85c9d00b83
--- /dev/null
+++ b/pkgs/by-name/dc/dcv/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "dcv";
+  version = "v0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "tokuhirom";
+    repo = "dcv";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-OwfGZq+ce6RNb5dhNHsQ15iMPoEp7QlaYIUVYIiVqmI=";
+  };
+
+  vendorHash = "sha256-xwTPb+eGsisYB9Jy7rG9tQlIbnKWTbAdXqJBsjB0YK0=";
+
+  # Don't use the vendored dependencies as they are out of sync with go.mod
+  # Instead, let Go download dependencies through the module proxy
+  proxyVendor = true;
+
+  # Build helper binaries for all architectures before the main build
+  # These helpers are embedded in the binary and used for container filesystem operations
+  preBuild = ''
+    make build-helpers
+  '';
+
+  # Strip debug symbols and DWARF tables to reduce binary size
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "TUI (Terminal User Interface) tool for monitoring Docker containers and Docker Compose applications";
+    homepage = "https://github.com/tokuhirom/dcv";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ FelixLusseau ];
+    mainProgram = "dcv";
+  };
+})
