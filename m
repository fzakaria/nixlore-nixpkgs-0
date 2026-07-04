From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kingfisher: init at 1.102.0
Date: Sat, 04 Jul 2026 13:40:58 +0000
Message-ID: <538380.patch.0f7b0a888692@nixpkgs.nixlore.dev>
In-Reply-To: <538380@nixpkgs.nixlore.dev>
References: <538380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538380/commits/0f7b0a8886927bb6f89d830b5aea0166870ae0b6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to detect leaked secrets and perform live validation

https://github.com/mongodb/kingfisher
---
 pkgs/by-name/ki/kingfisher/package.nix | 67 ++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ki/kingfisher/package.nix

diff --git a/pkgs/by-name/ki/kingfisher/package.nix b/pkgs/by-name/ki/kingfisher/package.nix
new file mode 100644
index 000000000000..89aecee69843
--- /dev/null
+++ b/pkgs/by-name/ki/kingfisher/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  boost,
+  cmake,
+  fetchFromGitHub,
+  libgit2,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  rust-jemalloc-sys,
+  rustPlatform,
+  sqlite,
+  versionCheckHook,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kingfisher";
+  version = "1.102.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mongodb";
+    repo = "kingfisher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ksTpxjBGYfZIFx93O0Wa+Z4qbLdur+5oETWHiH6BiNM=";
+  };
+
+  cargoHash = "sha256-+m7rDZvR1nJmNj1IPydQdMq+/Xl7yVdrUO42BxRmkQY=";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    libgit2
+    openssl
+    rust-jemalloc-sys
+    sqlite
+    zlib
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  env = {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+  };
+
+  doInstallCheck = true;
+
+  # Integration tests exceed memory limits and can crash
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to detect leaked secrets and perform live validation";
+    homepage = "https://github.com/mongodb/kingfisher";
+    changelog = "https://github.com/mongodb/kingfisher/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "kingfisher";
+  };
+})
