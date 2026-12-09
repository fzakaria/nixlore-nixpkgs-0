From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] aurelia: init at 0.5.7
Date: Wed, 09 Dec 2026 16:42:43 +0000
Message-ID: <599916.patch.ce29a9404305@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/ce29a9404305c80692629dc6e9a01eea9a0a01f8
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Drackrath/Aurelia/releases/tag/v0.5.7
---
 pkgs/by-name/au/aurelia/package.nix | 68 +++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/au/aurelia/package.nix

diff --git a/pkgs/by-name/au/aurelia/package.nix b/pkgs/by-name/au/aurelia/package.nix
new file mode 100644
index 000000000000..bb017d8c0775
--- /dev/null
+++ b/pkgs/by-name/au/aurelia/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  rustPackages_1_100,
+  fetchFromGitHub,
+  aws-lc,
+  cacert,
+  dbus,
+  nix-update-script,
+  pkg-config,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  xz,
+}:
+
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "aurelia";
+  version = "0.5.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Drackrath";
+    repo = "Aurelia";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9qgTdFaGWKDVGnhFx0dJqJnoEQJvC88V8uy8uSgIaeA=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    aws-lc
+    dbus
+    xz
+  ];
+
+  cargoHash = "sha256-eNpYSVqWdFI/Lt6ys+ttVtN6oPRz+Dg0NUekZ4oGHFQ=";
+
+  nativeCheckInputs = [
+    cacert
+    writableTmpDirAsHomeHook
+  ];
+
+  # Tests start HTTP servers on localhost
+  __darwinAllowLocalNetworking = true;
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Calls /usr/bin/plutil, which isn't available in the sandbox
+    "--skip=launch::stages::resolve_components::tests::app_bundle::native_runner_reads_binary_info_plists"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  checkType = "debug";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Headless command-line Steam client";
+    homepage = "https://github.com/Drackrath/Aurelia";
+    changelog = "https://github.com/Drackrath/Aurelia/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.unix;
+    mainProgram = "aurelia";
+  };
+})
