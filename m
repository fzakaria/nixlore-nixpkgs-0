From: =?utf-8?b?TWFyaXVzeiBgc2hkYCBHbGl3acWEc2tp?= <shd@nawia.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wcag-lsp: init at 0.5.12
Date: Thu, 16 Apr 2026 22:17:34 +0000
Message-ID: <510725.patch.ef116fb13e8b@nixpkgs.nixlore.dev>
In-Reply-To: <510725@nixpkgs.nixlore.dev>
References: <510725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510725/commits/ef116fb13e8b8c58d05c24652f56d0a2ed9f1ee4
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
index 000000000000..283349ba2a38
--- /dev/null
+++ b/pkgs/by-name/wc/wcag-lsp/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "wcag-lsp";
+  version = "0.5.12";
+
+  src = fetchFromGitHub {
+    owner = "maxischmaxi";
+    repo = pname;
+    rev = "v${version}";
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
+}
