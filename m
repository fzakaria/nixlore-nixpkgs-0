From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parsync: inti at 0.2.0
Date: Thu, 12 Mar 2026 13:24:03 +0000
Message-ID: <499261.patch.e6a48bc589af@nixpkgs.nixlore.dev>
In-Reply-To: <499261@nixpkgs.nixlore.dev>
References: <499261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499261/commits/e6a48bc589af41c85d8de5d69cf8733c00f11e51
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to parallel rsync-like pull sync over SSH

https://github.com/AlpinDale/parsync
---
 pkgs/by-name/pa/parsync/package.nix | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/pa/parsync/package.nix

diff --git a/pkgs/by-name/pa/parsync/package.nix b/pkgs/by-name/pa/parsync/package.nix
new file mode 100644
index 000000000000..ed6b3463855a
--- /dev/null
+++ b/pkgs/by-name/pa/parsync/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  sqlite,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "parsync";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "AlpinDale";
+    repo = "parsync";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XeHHfSrutKTL1JFxJrqo9K0lD2ZYuIxcxnusH6Q373M=";
+  };
+
+  cargoHash = "sha256-SHieyv7Kc9Qtx3C11wxjJTI28h2RDh+YY1Ks++Z1rQ8=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    openssl
+    sqlite
+    zlib
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  meta = {
+    description = "Tool to parallel rsync-like pull sync over SSH";
+    homepage = "https://github.com/AlpinDale/parsync";
+    changelog = "https://github.com/AlpinDale/parsync/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "parsync";
+  };
+})
