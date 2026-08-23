From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] introspectme: init at 0.0.2
Date: Sun, 23 Aug 2026 14:48:43 +0000
Message-ID: <555761.patch.a9d2577316ac@nixpkgs.nixlore.dev>
In-Reply-To: <555761@nixpkgs.nixlore.dev>
References: <555761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555761/commits/a9d2577316acd00f7d8981764bfae63b274d0fdb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for introspecting and analyzing GraphQL field suggestion errors

https://github.com/bountyyfi/IntrospectMe
---
 pkgs/by-name/in/introspectme/package.nix | 49 ++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/in/introspectme/package.nix

diff --git a/pkgs/by-name/in/introspectme/package.nix b/pkgs/by-name/in/introspectme/package.nix
new file mode 100644
index 000000000000..dcf617a1e2e4
--- /dev/null
+++ b/pkgs/by-name/in/introspectme/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "introspectme";
+  version = "0.0.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bountyyfi";
+    repo = "IntrospectMe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PQSfIbcY3vgJhi2OcG6wqFH6xiWcBylJhr1kWdlr0go=";
+  };
+
+  cargoHash = "sha256-UAcIwBrHuU7AbLXoSCwpT7cetioVNboG2rpDMPbnvR8=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    openssl
+    zstd
+  ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for introspecting and analyzing GraphQL field suggestion errors";
+    homepage = "https://github.com/bountyyfi/IntrospectMe";
+    changelog = "https://github.com/bountyyfi/IntrospectMe/releases/tag/${finalAttrs.src.tag}";
+    # SOURCE-AVAILABLE LICENSE, Version 0.0.1 - Effective February 15, 2026
+    # https://github.com/bountyyfi/IntrospectMe/blob/main/LICENSE
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "introspectme";
+  };
+})
