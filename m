From: "0xda157" <da157@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] porcelain: init at 0.1.0
Date: Sun, 16 Nov 2025 21:33:09 +0000
Message-ID: <462385.patch.39259f2264fd@nixpkgs.nixlore.dev>
In-Reply-To: <462385@nixpkgs.nixlore.dev>
References: <462385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462385/commits/39259f2264fd2a7992a5f5572d9fb74584e169d1
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/porcelain/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/po/porcelain/package.nix

diff --git a/pkgs/by-name/po/porcelain/package.nix b/pkgs/by-name/po/porcelain/package.nix
new file mode 100644
index 000000000000..7d84b51e23fd
--- /dev/null
+++ b/pkgs/by-name/po/porcelain/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "porcelain";
+  version = "0.1.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "da157";
+    repo = "porcelain";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Ghca4HLjz+GcCyxpl4MxRlaknL1g/mxW/riUBwyVzqU=";
+  };
+
+  cargoHash = "sha256-aWVBx/VPlRTBDMdUwpgsztH82vXdtc3Gulcnbz2tGNI=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI dollcode encoder and decoder";
+    homepage = "https://codeberg.org/da157/porcelain";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.da157 ];
+    mainProgram = "porcelain";
+  };
+})
