From: =?utf-8?b?TWFyaXVzeiBgc2hkYCBHbGl3acWEc2tp?= <shd@nawia.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wcag-lsp: init at 0.5.12
Date: Thu, 16 Apr 2026 23:33:55 +0000
Message-ID: <510740.patch.6559d1109b9a@nixpkgs.nixlore.dev>
In-Reply-To: <510740@nixpkgs.nixlore.dev>
References: <510740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510740/commits/6559d1109b9ade93facbed6a11c41a98165e7d9e
X-GitHub-Login: shdpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wc/wcag-lsp/package.nix | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/wc/wcag-lsp/package.nix

diff --git a/pkgs/by-name/wc/wcag-lsp/package.nix b/pkgs/by-name/wc/wcag-lsp/package.nix
new file mode 100644
index 000000000000..fd113902b8bb
--- /dev/null
+++ b/pkgs/by-name/wc/wcag-lsp/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wcag-lsp";
+  version = "0.5.12";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "maxischmaxi";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-mckcOY4gtfx4sHVTDBTe9aCgtkxQYPIQdwzihAH/Irw=";
+  };
+
+  cargoHash = "sha256-gNTBUUHdJVvbmbBR1M/Gnfxb/2PkNm8AvqF/inzh93c=";
+
+  meta = {
+    description = "A fast Language Server Protocol (LSP) implementation that checks HTML and JSX/TSX code for WCAG 2.1 accessibility violations in real-time.";
+    mainProgram = "wcag-lsp";
+    homepage = "https://github.com/maxischmaxi/wcag-lsp";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+})
