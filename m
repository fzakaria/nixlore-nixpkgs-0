From: =?utf-8?b?TWFyaXVzeiBgc2hkYCBHbGl3acWEc2tp?= <shd@nawia.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wcag-lsp: init at 0.5.12
Date: Thu, 16 Apr 2026 23:16:16 +0000
Message-ID: <510738.patch.43c32e103041@nixpkgs.nixlore.dev>
In-Reply-To: <510738@nixpkgs.nixlore.dev>
References: <510738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510738/commits/43c32e10304193c7c43fdef4fdfd81ba5160fd80
X-GitHub-Login: shdpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wc/wcag-lsp/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/wc/wcag-lsp/package.nix

diff --git a/pkgs/by-name/wc/wcag-lsp/package.nix b/pkgs/by-name/wc/wcag-lsp/package.nix
new file mode 100644
index 000000000000..f00da1f0b7cd
--- /dev/null
+++ b/pkgs/by-name/wc/wcag-lsp/package.nix
@@ -0,0 +1,27 @@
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
