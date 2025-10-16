From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-tool-tui: init at 0.5.1
Date: Thu, 16 Oct 2025 10:25:13 +0000
Message-ID: <452543.patch.8598b9e738db@nixpkgs.nixlore.dev>
In-Reply-To: <452543@nixpkgs.nixlore.dev>
References: <452543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452543/commits/8598b9e738dbb56e6081f8df6e88ce6d8db8a74a
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fr/framework-tool-tui/package.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/fr/framework-tool-tui/package.nix

diff --git a/pkgs/by-name/fr/framework-tool-tui/package.nix b/pkgs/by-name/fr/framework-tool-tui/package.nix
new file mode 100644
index 000000000000..df7402cb8877
--- /dev/null
+++ b/pkgs/by-name/fr/framework-tool-tui/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  udev,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "framework-tool-tui";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "grouzen";
+    repo = "framework-tool-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R4/VeymmthI96PJt7XsKRYz1Y8QW/lV90HvJgt+e+hI=";
+  };
+
+  cargoHash = "sha256-tDNYkV5MWb4+co/gwjpAt/M7yJbEWrryieJoBuXmY8M=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ udev ];
+
+  meta = {
+    description = "TUI for controlling and monitoring Framework Computers hardware";
+    longDescription = ''
+      A snappy TUI dashboard for controlling and monitoring your Framework Laptop hardware —
+      charging, privacy, lighting, USB PD ports, and more.
+    '';
+    homepage = "https://github.com/grouzen/framework-tool-tui";
+    changelog = "https://github.com/grouzen/framework-tool-tui/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      griffi-gh
+      autra
+    ];
+    mainProgram = "framework-tool-tui";
+  };
+})
