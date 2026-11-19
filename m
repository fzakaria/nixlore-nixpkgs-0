From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdftilecut: init at 0.6
Date: Thu, 19 Nov 2026 21:30:34 +0000
Message-ID: <590613.patch.cb7fafaab989@nixpkgs.nixlore.dev>
In-Reply-To: <590613@nixpkgs.nixlore.dev>
References: <590613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590613/commits/cb7fafaab98973266f211f9c91fe7885c339e7d3
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdftilecut/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdftilecut/package.nix

diff --git a/pkgs/by-name/pd/pdftilecut/package.nix b/pkgs/by-name/pd/pdftilecut/package.nix
new file mode 100644
index 000000000000..e0b6347ed0cf
--- /dev/null
+++ b/pkgs/by-name/pd/pdftilecut/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  qpdf,
+  libjpeg,
+  libz,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "pdftilecut";
+  version = "0.6";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "oxplot";
+    repo = "pdftilecut";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qKcwGLoKyBJ0Fej2rjlwpHb2bpFfMNiCsgINV7uufEA=";
+  };
+
+  buildInputs = [
+    qpdf
+    libjpeg
+    libz
+  ];
+
+  vendorHash = "sha256-HX6OFmVPAIDhzXyAT/rk8OdsR10fDx6ellkMfvKrsT4=";
+
+  meta = {
+    description = "Sub-divide a PDF page(s) into smaller pages to print them on small form printers";
+    homepage = "https://github.com/oxplot/pdftilecut";
+    license = "lib.licenses.bsd3";
+    maintainers = with lib.maintainers; [ hzeller ];
+    mainProgram = "pdftilecut";
+  };
+})
