From: "Ladas552" <me@ladas552.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] norgolith-plugin-sdk: init at 1.1.1
Date: Fri, 17 Jul 2026 20:28:07 +0000
Message-ID: <543045.patch.a34d4902af8b@nixpkgs.nixlore.dev>
In-Reply-To: <543045@nixpkgs.nixlore.dev>
References: <543045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543045/commits/a34d4902af8b94f57d0e6b11b843670fe0be95fb
X-GitHub-Login: Ladas552
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../no/norgolith-plugin-sdk/package.nix       | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/no/norgolith-plugin-sdk/package.nix

diff --git a/pkgs/by-name/no/norgolith-plugin-sdk/package.nix b/pkgs/by-name/no/norgolith-plugin-sdk/package.nix
new file mode 100644
index 000000000000..b5fe9dc92375
--- /dev/null
+++ b/pkgs/by-name/no/norgolith-plugin-sdk/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "norgolith-plugin-sdk";
+  version = "1.1.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "norgolith";
+    repo = "core";
+    tag = "norgolith-plugin-sdk-v${finalAttrs.version}";
+    hash = "sha256-jL8Ajv3K70t1eXttqtrm9WoN9QRW6aucK380iJn3ACw=";
+  };
+
+  cargoHash = "sha256-KhsNCVZAFDWVlxTzkpTdDT6RqE9j+nejTj0botqywvM=";
+
+  cargoRoot = "sdk";
+  buildAndTestSubdir = "sdk";
+
+  meta = {
+    description = "SDK for building Norgolith plugins";
+    homepage = "https://norgolith.dev";
+    changelog = "https://github.com/norgolith/core/releases/tag/norgolith-plugin-sdk-v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.Ladas552 ];
+    mainProgram = "norgolith-plugin-sdk";
+  };
+})
