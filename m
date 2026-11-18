From: "Ilia Maslakov" <il.smind@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bluerig: init at 1.0.2
Date: Wed, 18 Nov 2026 18:37:01 +0000
Message-ID: <590022.patch.23ad58ddcb8b@nixpkgs.nixlore.dev>
In-Reply-To: <590022@nixpkgs.nixlore.dev>
References: <590022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590022/commits/23ad58ddcb8b7990b131af6b36f07a4bc303cca6
X-GitHub-Login: ilia-maslakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ilia Maslakov <il.smind@gmail.com>
---
 pkgs/by-name/bl/bluerig/package.nix | 80 +++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/bl/bluerig/package.nix

diff --git a/pkgs/by-name/bl/bluerig/package.nix b/pkgs/by-name/bl/bluerig/package.nix
new file mode 100644
index 000000000000..3b5e5aeed9ae
--- /dev/null
+++ b/pkgs/by-name/bl/bluerig/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  gettext,
+  glib,
+  json-glib,
+  slang,
+  gpm,
+  lua5_4,
+  check,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bluerig";
+  version = "1.0.2";
+
+  src = fetchurl {
+    url = "https://github.com/blue-panels/bluerig/releases/download/bluerig-${finalAttrs.version}/bluerig-${finalAttrs.version}.tar.gz";
+    hash = "sha256-zlBtgLimj8QejeIoeT3uYaUhoBYLdUbysdeDMoHtMeo=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gettext
+  ];
+
+  buildInputs = [
+    glib
+    json-glib
+    slang
+    lua5_4
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ gpm ];
+
+  checkInputs = [ check ];
+
+  mesonFlags = [
+    (lib.mesonOption "screen" "slang")
+    (lib.mesonEnable "gpm" stdenv.hostPlatform.isLinux)
+    (lib.mesonEnable "lua" true)
+    (lib.mesonEnable "nls" true)
+    (lib.mesonEnable "x11" false)
+    (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
+  ];
+
+  doCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=bluerig-(.*)" ];
+  };
+
+  meta = {
+    description = "Terminal IDE, a continuation of cooledit";
+    homepage = "https://github.com/blue-panels/bluerig";
+    changelog = "https://github.com/blue-panels/bluerig/blob/bluerig-${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      gpl3Plus
+      lgpl21Plus
+      lgpl3Plus
+      bsd3
+      mit
+    ];
+    maintainers = with lib.maintainers; [ ilia-maslakov ];
+    mainProgram = "bluerig";
+    platforms = lib.platforms.unix;
+  };
+})
