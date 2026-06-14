From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openocd-unstable: init at 0.12.0-unstable-2026-06-11
Date: Sun, 14 Jun 2026 14:18:40 +0000
Message-ID: <531668.patch.02b90f3b1cea@nixpkgs.nixlore.dev>
In-Reply-To: <531668@nixpkgs.nixlore.dev>
References: <531668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531668/commits/02b90f3b1cea95bc06989f4c7b70fc514324a5a6
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias J. Kannwischer <matthias@zerorisc.com>
---
 pkgs/by-name/op/openocd-unstable/package.nix | 30 ++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/op/openocd-unstable/package.nix

diff --git a/pkgs/by-name/op/openocd-unstable/package.nix b/pkgs/by-name/op/openocd-unstable/package.nix
new file mode 100644
index 000000000000..9b0384415ce0
--- /dev/null
+++ b/pkgs/by-name/op/openocd-unstable/package.nix
@@ -0,0 +1,30 @@
+{
+  openocd,
+  autoreconfHook,
+  lib,
+  fetchFromGitHub,
+}:
+
+openocd.overrideAttrs (
+  finalAttrs: old: {
+    pname = "openocd-unstable";
+    version = "0.12.0-unstable-2026-06-11";
+    src = fetchFromGitHub {
+      owner = "openocd-org";
+      repo = "openocd";
+      rev = "1bf1ac444a96d9151ae53a1ccf5adf16f8e25e75";
+      hash = "sha256-AuGuy0h8pYVcX8GpW4R/pBHmHsRZEGzqU3KLCmkSAs8=";
+      fetchSubmodules = false;
+    };
+    nativeBuildInputs = old.nativeBuildInputs ++ [
+      autoreconfHook
+    ];
+    meta = openocd.meta // {
+      description = "Free and Open On-Chip Debugging, In-System Programming and Boundary-Scan Testing (git snapshot)";
+      homepage = "https://github.com/openocd-org/openocd";
+      maintainers = with lib.maintainers; [
+        mkannwischer
+      ];
+    };
+  }
+)
