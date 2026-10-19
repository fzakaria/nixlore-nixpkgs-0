From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fast-resume: init at 2.14.0
Date: Mon, 19 Oct 2026 08:41:49 +0000
Message-ID: <575884.patch.4ddda7685e8d@nixpkgs.nixlore.dev>
In-Reply-To: <575884@nixpkgs.nixlore.dev>
References: <575884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575884/commits/4ddda7685e8d0d6b85d444bf3cf7eec491c4acce
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast-resume/package.nix | 63 +++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/fa/fast-resume/package.nix

diff --git a/pkgs/by-name/fa/fast-resume/package.nix b/pkgs/by-name/fa/fast-resume/package.nix
new file mode 100644
index 000000000000..dbb4f13d3ec0
--- /dev/null
+++ b/pkgs/by-name/fa/fast-resume/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  sqlite,
+  zstd,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fast-resume";
+  version = "2.14.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "angristan";
+    repo = "fast-resume";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-J8KCli0q7BiUU1eXbbWfkYWvKaNgMY0GtfG+nwb8qOg=";
+  };
+
+  cargoHash = "sha256-2TaKJfNGbhzB17KUFyJp27DBRt3S8QnpqS8xvdZPjIs=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    sqlite
+    zstd
+  ];
+
+  env = {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  # Upstream ships the binary as `fr` and provides `fast-resume` as an alias
+  postInstall = ''
+    ln -s fr "$out/bin/fast-resume"
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Find that one coding agent session you want to get back to";
+    homepage = "https://github.com/angristan/fast-resume";
+    changelog = "https://github.com/angristan/fast-resume/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      angristan
+    ];
+    mainProgram = "fr";
+  };
+})
