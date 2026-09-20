From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lonkero: init at 3.7.3
Date: Sun, 20 Sep 2026 00:12:22 +0000
Message-ID: <565079.patch.9f33e9a812f2@nixpkgs.nixlore.dev>
In-Reply-To: <565079@nixpkgs.nixlore.dev>
References: <565079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565079/commits/9f33e9a812f200968bb08c1199135f1c4345d53d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scanner for penetration testing

https://github.com/bountyyfi/lonkero
---
 pkgs/by-name/lo/lonkero/package.nix | 64 +++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/lo/lonkero/package.nix

diff --git a/pkgs/by-name/lo/lonkero/package.nix b/pkgs/by-name/lo/lonkero/package.nix
new file mode 100644
index 000000000000..eb69930a788d
--- /dev/null
+++ b/pkgs/by-name/lo/lonkero/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  zlib,
+  zstd,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lonkero";
+  version = "3.7.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bountyyfi";
+    repo = "lonkero";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kgior5JHLTcGdjYNxNvtQpJWPY6a7vEtl8qBuZuzKbc=";
+  };
+
+  cargoHash = "sha256-do4GTrSXfdtKFpauL5MdFMrKMLJ3Ol0wIz2cr16pimQ=";
+
+  postPatch = ''
+    substituteInPlace src/cli/main.rs \
+      --replace-fail "3.5.0" "${finalAttrs.version}"
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    openssl
+    zlib
+    zstd
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+    DO_NOT_FORMAT = "true";
+  };
+
+  doCheck = false;
+
+  meta = {
+    description = "Scanner for penetration testing";
+    homepage = "https://github.com/bountyyfi/lonkero";
+    changelog = "https://github.com/bountyyfi/lonkero/releases/tag/${finalAttrs.src.tag}";
+    license = {
+      fullName = "Bountyy Source-Available License 2.1";
+      shortName = "lonkero-source-available";
+      url = "https://github.com/bountyyfi/lonkero/blob/main/LICENSE";
+      free = false;
+      redistributable = false;
+    };
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "lonkero";
+  };
+})
