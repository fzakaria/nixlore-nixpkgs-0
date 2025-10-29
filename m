From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faustlsp: init at unstable-2025-10-29
Date: Wed, 29 Oct 2025 16:11:13 +0000
Message-ID: <456763.patch.f52f3ec6f291@nixpkgs.nixlore.dev>
In-Reply-To: <456763@nixpkgs.nixlore.dev>
References: <456763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456763/commits/f52f3ec6f291c096478da0fce47aa6b78589f3ca
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faustlsp/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/fa/faustlsp/package.nix

diff --git a/pkgs/by-name/fa/faustlsp/package.nix b/pkgs/by-name/fa/faustlsp/package.nix
new file mode 100644
index 000000000000..fd32f2f6fe2f
--- /dev/null
+++ b/pkgs/by-name/fa/faustlsp/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "faustlsp";
+  version = "0-unstable-2025-10-29";
+
+  src = fetchFromGitHub {
+    owner = "grame-cncm";
+    repo = "faustlsp";
+    rev = "017e28bbf03cf632118a0a7e0d5dbe0c6a6ea52e";
+    hash = "sha256-cidOJYQf58+zS9HlTJkzUy7zStHuX8bVhf4EkG9qR5k=";
+  };
+
+  vendorHash = "sha256-9qARh53TboBuTYp6kGxR53yjDkix0CKIt1VPYBmg0dY=";
+
+  proxyVendor = true;
+
+  doCheck = false;
+
+  meta = {
+    description = "Language Server Protocol (LSP) implementation for the Faust programming language";
+    homepage = "https://github.com/grame-cncm/faustlsp";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ magnetophon ];
+    mainProgram = "faustlsp";
+    platforms = lib.platforms.all;
+  };
+})
