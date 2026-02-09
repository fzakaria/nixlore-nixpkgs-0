From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aasvg-rs: init at 1.0.0
Date: Mon, 09 Feb 2026 05:57:34 +0000
Message-ID: <488607.patch.a906f78565ef@nixpkgs.nixlore.dev>
In-Reply-To: <488607@nixpkgs.nixlore.dev>
References: <488607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488607/commits/a906f78565efcf4547078334e3911de7942fb2d8
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aasvg-rs/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/aa/aasvg-rs/package.nix

diff --git a/pkgs/by-name/aa/aasvg-rs/package.nix b/pkgs/by-name/aa/aasvg-rs/package.nix
new file mode 100644
index 000000000000..1331b8135e05
--- /dev/null
+++ b/pkgs/by-name/aa/aasvg-rs/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "aasvg-rs";
+  version = "1.0.0";
+
+  src = fetchCrate {
+    inherit (finalAttrs) version;
+    pname = "aasvg-cli";
+    hash = "sha256-0qGCXHSCTg2yXLxREOfY7lOA3ZQCNFvST6GTBIsG/f4=";
+  };
+
+  cargoHash = "sha256-zl3IPKKG738cr1Au4Vw9SRstgOp57hM/JhPRNl0VsII=";
+
+  meta = {
+    description = "CLI tool to convert ASCII art diagrams to SVG";
+    homepage = "https://github.com/bearcove/aasvg-rs";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ chillcicada ];
+    mainProgram = "aasvg";
+  };
+})
