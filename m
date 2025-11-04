From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bit-logo: init at 0.1.0
Date: Tue, 04 Nov 2025 07:56:04 +0000
Message-ID: <458374.patch.8be927c14a3d@nixpkgs.nixlore.dev>
In-Reply-To: <458374@nixpkgs.nixlore.dev>
References: <458374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458374/commits/8be927c14a3d3f2d9349f5358d316b7089dd32eb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bit-logo/package.nix | 39 ++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/bi/bit-logo/package.nix

diff --git a/pkgs/by-name/bi/bit-logo/package.nix b/pkgs/by-name/bi/bit-logo/package.nix
new file mode 100644
index 000000000000..8a040478d13b
--- /dev/null
+++ b/pkgs/by-name/bi/bit-logo/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "bit-logo";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "superstarryeyes";
+    repo = "bit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VpAunQUttuuC+yrACD8piqKbiiTaAfKdJ/ZthvQijXI=";
+  };
+
+  vendorHash = "sha256-ZQ5SbjQPngVUgGklADfNSM43ks3948ilDKdmxh2sq6A=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal ANSI Logo Designer & Font Library";
+    longDescription = ''
+      CLI/TUI logo designer + ANSI font library with gradient colors,
+      shadows, and multi-format export.
+    '';
+    homepage = "https://github.com/superstarryeyes/bit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "bit-logo";
+  };
+})
