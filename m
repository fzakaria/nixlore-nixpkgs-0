From: "ricmaps" <ricardomapurungajunior@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forth-lsp: init at 0.8.2
Date: Mon, 10 Aug 2026 18:43:27 +0000
Message-ID: <551225.patch.1b6508d25a2b@nixpkgs.nixlore.dev>
In-Reply-To: <551225@nixpkgs.nixlore.dev>
References: <551225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551225/commits/1b6508d25a2bdad041433c657081646bbb6b28e6
X-GitHub-Login: ricardomaps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forth-lsp/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/fo/forth-lsp/package.nix

diff --git a/pkgs/by-name/fo/forth-lsp/package.nix b/pkgs/by-name/fo/forth-lsp/package.nix
new file mode 100644
index 000000000000..2321a9b681ca
--- /dev/null
+++ b/pkgs/by-name/fo/forth-lsp/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "forth-lsp";
+  version = "0.8.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "AlexanderBrevig";
+    repo = "forth-lsp";
+    rev = "38078e5dda88ab20ef6c3b4575f64b154a9f11a8";
+    hash = "sha256-5NlWlByZOU9VZ99RWpW0x8kTnymrsTPnjiRREZk0jig=";
+  };
+
+  cargoHash = "sha256-wLS6JhagnwUjDLgVOMostZl+f+cPscqE5TsPrHiykKI=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "LSP for the Forth programming language";
+    homepage = "https://github.com/AlexanderBrevig/forth-lsp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ricardomaps ];
+    mainProgram = "forth-lsp";
+    platforms = lib.platforms.unix;
+  };
+})
