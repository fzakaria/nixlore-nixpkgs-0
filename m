From: "eli n chokeir" <ltpie12345+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazykube: init at 0.10.3
Date: Mon, 26 Jan 2026 22:37:03 +0000
Message-ID: <484187.patch.6d3d88d53449@nixpkgs.nixlore.dev>
In-Reply-To: <484187@nixpkgs.nixlore.dev>
References: <484187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484187/commits/6d3d88d53449ea9ce53bcc3d142a4c35e4084c27
X-GitHub-Login: ltpie123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazykube/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/la/lazykube/package.nix

diff --git a/pkgs/by-name/la/lazykube/package.nix b/pkgs/by-name/la/lazykube/package.nix
new file mode 100644
index 000000000000..1cce72fa974a
--- /dev/null
+++ b/pkgs/by-name/la/lazykube/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "lazykube";
+  version = "0.10.3";
+
+  src = fetchFromGitHub {
+    owner = "TNK-Studio";
+    repo = "lazykube";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xfGzbjaH7dHeLWEaoRcYx5Gc3w4a4Kk1a1gG/EbXmSg=";
+  };
+
+  vendorHash = "sha256-3D+CElXHJv1WmBnO32hS4vW5VXXlNR3LwyGMtQJh3xs=";
+
+  subPackages = [ "cmd/lazykube" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Simple terminal UI for managing Kubernetes";
+    longDescription = ''
+      lazykube is a terminal-based UI for Kubernetes that provides an easy way to
+      browse and manage Kubernetes clusters with mouse and keyboard navigation.
+    '';
+    homepage = "https://github.com/TNK-Studio/lazykube";
+    changelog = "https://github.com/TNK-Studio/lazykube/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    mainProgram = "lazykube";
+    platforms = lib.platforms.unix;
+  };
+})
