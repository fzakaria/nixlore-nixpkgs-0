From: "Andrew Voynov" <andrewvoynov.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typst-ansi-hl: init at 0.4.0
Date: Sun, 01 Feb 2026 08:46:25 +0000
Message-ID: <485870.patch.224764d44b5c@nixpkgs.nixlore.dev>
In-Reply-To: <485870@nixpkgs.nixlore.dev>
References: <485870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485870/commits/224764d44b5c69fabe0a09a56996eaee2e0daf39
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful tool to highlight Typst code in Discord code blocks and in terminal.
---
 pkgs/by-name/ty/typst-ansi-hl/package.nix | 33 +++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ty/typst-ansi-hl/package.nix

diff --git a/pkgs/by-name/ty/typst-ansi-hl/package.nix b/pkgs/by-name/ty/typst-ansi-hl/package.nix
new file mode 100644
index 000000000000..3dab1e846ada
--- /dev/null
+++ b/pkgs/by-name/ty/typst-ansi-hl/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "typst-ansi-hl";
+  version = "0.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "frozolotl";
+    repo = "typst-ansi-hl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WiWGZ/rndbW2jcP/rNikRVqY/+R4ScZc084RFDU0OCk=";
+  };
+
+  cargoHash = "sha256-LUUu97gxT1oy8Dr/3KgxErvy2YunlHaRta0o5YTysqM=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/frozolotl/typst-ansi-hl/releases/tag/v${finalAttrs.version}";
+    description = "Highlights your Typst code using ANSI escape sequences";
+    homepage = "https://github.com/frozolotl/typst-ansi-hl";
+    license = lib.licenses.eupl12;
+    mainProgram = "typst-ansi-hl";
+    maintainers = with lib.maintainers; [ andrew15-5 ];
+  };
+})
