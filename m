From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtr: init at 0.1.11
Date: Tue, 10 Feb 2026 04:03:09 +0000
Message-ID: <488941.patch.fed103dcf906@nixpkgs.nixlore.dev>
In-Reply-To: <488941@nixpkgs.nixlore.dev>
References: <488941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488941/commits/fed103dcf906aa9cfc368cb6681c71ed2c969a81
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds xtr to nixpkgs.
xtr is used for rust packages using gettext during development.
This tool was needed when using cargo-i18n.
---
 pkgs/by-name/xt/xtr/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/xt/xtr/package.nix

diff --git a/pkgs/by-name/xt/xtr/package.nix b/pkgs/by-name/xt/xtr/package.nix
new file mode 100644
index 000000000000..2805b788227c
--- /dev/null
+++ b/pkgs/by-name/xt/xtr/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "xtr";
+  version = "0.1.11";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-ouuctuXZp97OWfM8IfJUMG9WdVji6WCGD2L5mXWHs/I=";
+  };
+
+  cargoHash = "sha256-1nqFGYbW8d4I+H2yyD/cyUE0UmYpYgy5pQ/0aDKpP5w=";
+
+  meta = {
+    description = "Extract strings from a rust crate to be translated with gettext";
+    homepage = "https://crates.io/crates/xtr";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ pineapplehunter ];
+    mainProgram = "xtr";
+  };
+})
