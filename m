From: "Rachit Kumar Verma" <rachitverma1122@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] eilmeldung: init at 1.7.2
Date: Sat, 08 Aug 2026 19:29:24 +0000
Message-ID: <550571.patch.d241d4632b68@nixpkgs.nixlore.dev>
In-Reply-To: <550571@nixpkgs.nixlore.dev>
References: <550571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550571/commits/d241d4632b6876e1591051397708f1f020982246
X-GitHub-Login: rachitvrma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

christo-auer confirmed willingness to co-maintain here:
https://github.com/christo-auer/eilmeldung/issues/288#issuecomment-5226599702

Assisted-by: Claude (Claude Sonnet 5, Anthropic)
---
 pkgs/by-name/ei/eilmeldung/package.nix | 66 ++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ei/eilmeldung/package.nix

diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
new file mode 100644
index 000000000000..0ea1a2a1f359
--- /dev/null
+++ b/pkgs/by-name/ei/eilmeldung/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  perl,
+  openssl,
+  libxml2,
+  sqlite,
+  glib,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "eilmeldung";
+  version = "1.7.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "christo-auer";
+    repo = "eilmeldung";
+    tag = finalAttrs.version;
+    hash = "sha256-QCGtuf1XSLpWr72GYUsz20JllWHNJ7Q4cAtNTywi4JM=";
+  };
+
+  cargoHash = "sha256-8ICcVeL/wFcrWbdmvu3HVHVsts9541ZkBtxDamLjcok=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    perl
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    openssl
+    libxml2
+    sqlite
+  ];
+
+  BINDGEN_EXTRA_CLANG_ARGS = lib.concatStringsSep " " [
+    "-I${lib.getDev glib}/include/glib-2.0"
+    "-I${lib.getLib glib}/lib/glib-2.0/include/"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Feature-rich TUI RSS reader based on the news-flash library";
+    homepage = "https://github.com/christo-auer/eilmeldung";
+    changelog = "https://github.com/christo-auer/eilmeldung/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      christo-auer
+      rachitvrma
+    ];
+    mainProgram = "eilmeldung";
+  };
+})
