From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mandelbrot-cli: init at 0-unstable-2025-07-16
Date: Sun, 27 Jul 2025 03:59:01 +0000
Message-ID: <428756.patch.7c886e986090@nixpkgs.nixlore.dev>
In-Reply-To: <428756@nixpkgs.nixlore.dev>
References: <428756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428756/commits/7c886e98609084947c3ddeefc1ee848a75cd7180
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mandelbrot-cli/package.nix | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ma/mandelbrot-cli/package.nix

diff --git a/pkgs/by-name/ma/mandelbrot-cli/package.nix b/pkgs/by-name/ma/mandelbrot-cli/package.nix
new file mode 100644
index 000000000000..0ea9f1369927
--- /dev/null
+++ b/pkgs/by-name/ma/mandelbrot-cli/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mandelbrot-cli";
+  version = "0-unstable-2025-07-16";
+
+  src = fetchFromGitHub {
+    owner = "IronstoneInnovation";
+    repo = "mandelbrot_cli";
+    rev = "36a43d4feace4ac346c6da78262278d4deb6bb94";
+    hash = "sha256-RGv/B2Zi2hqHWPbo67vTlJIIci3a0tyIgD5+Tnf0yiY=";
+  };
+
+  cargoHash = "sha256-nOhg3nDWGA+0g499EnsX5TNwnZM2NcpqHiyQujOM3OI=";
+
+  meta = {
+    description = "A CLI for generating images of the Mandelbrot Set";
+    homepage = "https://github.com/IronstoneInnovation/mandelbrot_cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "mandelbrot-cli";
+  };
+})
