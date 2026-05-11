From: "Linus Dikomey" <l.dikomey03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zapp: init at 1.0.0
Date: Mon, 11 May 2026 20:24:27 +0000
Message-ID: <519144.patch.456526539134@nixpkgs.nixlore.dev>
In-Reply-To: <519144@nixpkgs.nixlore.dev>
References: <519144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519144/commits/456526539134b3a65dc01338cf8d3fed5b79f745
X-GitHub-Login: LinusDikomey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapp/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/za/zapp/package.nix

diff --git a/pkgs/by-name/za/zapp/package.nix b/pkgs/by-name/za/zapp/package.nix
new file mode 100644
index 000000000000..aacfa418296c
--- /dev/null
+++ b/pkgs/by-name/za/zapp/package.nix
@@ -0,0 +1,28 @@
+{
+  rustPlatform,
+  lib,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zapp";
+  version = "1.0.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "zsa";
+    repo = "zapp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0gf1famCPfsShYyankk9/Y/aA8/XbCbOJVmdNl416jk=";
+  };
+
+  cargoHash = "sha256-0jmYOfuAfmq8vJvWww6WHjt1J5nRbDDFNFi/vN5ANk8=";
+
+  meta = {
+    description = "A cross-platform CLI tool for flashing ZSA keyboards";
+    homepage = "https://github.com/zsa/zapp";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ linusdikomey ];
+    mainProgram = "zapp";
+    platforms = lib.platforms.all;
+  };
+})
