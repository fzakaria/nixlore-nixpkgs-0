From: "peigongdsd" <peigong2013@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phantun: init at 0.8.1
Date: Sun, 12 Jul 2026 17:37:50 +0000
Message-ID: <541123.patch.8540bcedbad3@nixpkgs.nixlore.dev>
In-Reply-To: <541123@nixpkgs.nixlore.dev>
References: <541123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541123/commits/8540bcedbad30e986961502c18530eb47f0e7140
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phantun/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ph/phantun/package.nix

diff --git a/pkgs/by-name/ph/phantun/package.nix b/pkgs/by-name/ph/phantun/package.nix
new file mode 100644
index 000000000000..fe3e29a2c2a2
--- /dev/null
+++ b/pkgs/by-name/ph/phantun/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "phantun";
+  version = "0.8.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dndx";
+    repo = "phantun";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Syz2W0IYm9nzu2Ph09uJxeo/odznDC9aMe+TEMhWurc=";
+  };
+
+  cargoHash = "sha256-xvWk1OmF/oWc2Pw3rxkkRNZ63XSkSf41klzQz1+2O9I=";
+
+  postInstall = ''
+    mv "$out/bin/client" "$out/bin/phantun_client"
+    mv "$out/bin/server" "$out/bin/phantun_server"
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  postVersionCheck = ''
+    "$out/bin/phantun_server" --version | grep -F "${finalAttrs.version}"
+  '';
+
+  meta = {
+    description = "Lightweight and fast UDP to TCP obfuscator";
+    homepage = "https://github.com/dndx/phantun";
+    changelog = "https://github.com/dndx/phantun/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ peigongdsd ];
+    mainProgram = "phantun_client";
+    platforms = lib.platforms.linux;
+  };
+})
