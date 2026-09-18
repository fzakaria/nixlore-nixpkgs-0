From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arf: init at 0.5.2
Date: Fri, 18 Sep 2026 14:52:24 +0000
Message-ID: <564616.patch.97750273c2e0@nixpkgs.nixlore.dev>
In-Reply-To: <564616@nixpkgs.nixlore.dev>
References: <564616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564616/commits/97750273c2e0f79610fbe92c1462dbaa5befca58
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arf/package.nix | 63 +++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ar/arf/package.nix

diff --git a/pkgs/by-name/ar/arf/package.nix b/pkgs/by-name/ar/arf/package.nix
new file mode 100644
index 000000000000..1d0caf278046
--- /dev/null
+++ b/pkgs/by-name/ar/arf/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+  air-formatter,
+  rWrapper,
+  rPackages,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "arf";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "eitsupi";
+    repo = "arf";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-cmIx03Ll5HryrrHAmQ2B5WenAmIWqehCM3MzjoGSvyk=";
+  };
+
+  cargoHash = "sha256-q5Xe95JfkqzNv1CzBFDg/WKqu4g4vnrKLE52qPDU2Bo=";
+
+  nativeBuildInputs = [
+    # Tests access home
+    writableTmpDirAsHomeHook
+  ];
+
+  nativeCheckInputs = [
+    air-formatter
+    (rWrapper.override {
+      packages = with rPackages; [
+        askpass
+        dplyr
+      ];
+    })
+  ];
+
+  checkFlags = [
+    # Writes a script with #!/bin/sh as the hashbang and tries to execute it
+    "--skip=external::formatter::tests::formatter_process_failure_is_returned_as_an_error"
+    "--skip=input::bracketed_paste_handles_basic_long_multiline_and_multibyte_text"
+    "--skip=input::unicode_output_preserves_wide_and_combining_characters"
+    "--skip=output::askpass_does_not_echo_the_password_in_terminal_output"
+    "--skip=reprex::rlang_error_detection_records_failure_status"
+    "--skip=history::history_menu_selection_replaces_existing_buffer"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cross-platform R console written in Rust";
+    homepage = "https://github.com/eitsupi/arf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chvp ];
+    mainProgram = "arf";
+    platforms = lib.platforms.unix;
+  };
+})
