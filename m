From: "nescias" <nescias@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequoia-parcimonie: init at 0.1.0
Date: Fri, 01 May 2026 17:08:19 +0000
Message-ID: <515544.patch.7557e22b257c@nixpkgs.nixlore.dev>
In-Reply-To: <515544@nixpkgs.nixlore.dev>
References: <515544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515544/commits/7557e22b257ce6a82321edff5301e3ccdf0df2aa
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../by-name/se/sequoia-parcimonie/package.nix | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/se/sequoia-parcimonie/package.nix

diff --git a/pkgs/by-name/se/sequoia-parcimonie/package.nix b/pkgs/by-name/se/sequoia-parcimonie/package.nix
new file mode 100644
index 000000000000..59b3c3e2ffe8
--- /dev/null
+++ b/pkgs/by-name/se/sequoia-parcimonie/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  openssl,
+  nettle,
+  sqlite,
+  pkg-config,
+}:
+rustPlatform.buildRustPackage (final: {
+  pname = "sequoia-parcimonie";
+  version = "0.1.0";
+
+  src = fetchFromGitLab {
+    owner = "sequoia-pgp";
+    repo = "sequoia-parcimonie";
+    tag = "v${final.version}";
+    hash = "sha256-zWwIpzfyuF8dcO5g41HEyeHJY1MKykdwbdOkQ5tdqq0=";
+  };
+
+  cargoHash = "sha256-r8HvObNbAmM0hWEti/QSsBi0F1Pp5pCtTmHw5pZm580=";
+
+  buildInputs = [
+    openssl.dev
+    nettle.dev
+    sqlite.dev
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://gitlab.com/sequoia-pgp/sequoia-parcimonie";
+    license = lib.licenses.lgpl2Plus;
+    mainProgram = "sq-parcimonie";
+  };
+})
