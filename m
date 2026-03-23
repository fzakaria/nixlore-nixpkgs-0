From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feedr: init at 0.5.0
Date: Mon, 23 Mar 2026 15:36:04 +0000
Message-ID: <502685.patch.923800bbb829@nixpkgs.nixlore.dev>
In-Reply-To: <502685@nixpkgs.nixlore.dev>
References: <502685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502685/commits/923800bbb829c6f8917a0152c90f241bb384837f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feedr/package.nix | 56 +++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/fe/feedr/package.nix

diff --git a/pkgs/by-name/fe/feedr/package.nix b/pkgs/by-name/fe/feedr/package.nix
new file mode 100644
index 000000000000..902e3934315c
--- /dev/null
+++ b/pkgs/by-name/fe/feedr/package.nix
@@ -0,0 +1,56 @@
+{
+  stdenvNoCC,
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "feedr";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "bahdotsh";
+    repo = "feedr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-owdJDY61170g28Ujnwzt/8dZ+uyPHlM0iXRyfOL9gls=";
+  };
+
+  cargoHash = "sha256-gl6kiDNvRzn5ZG6syuZ9Y8EgwcHpr+5lVEmn3mI5qSw=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  checkFlags = [
+    # Those tests require network access, which is not available in the sandbox.
+    # Error: Failed to parse RSS feed: Failed to fetch feed
+    "--skip=test_mixed_feeds"
+    "--skip=test_rss_feed_parsing"
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    # event loop thread panicked
+    "--skip=test_problematic_feeds"
+    "--skip=test_reddit_style_atom_feeds"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    changelog = "https://github.com/bahdotsh/feedr/releases/tag/${finalAttrs.src.tag}";
+    description = "Feature-rich terminal-based RSS/Atom feed reader written in Rust";
+    longDescription = "Feedr is a modern terminal-based RSS/Atom feed reader with advanced filtering, categorization, and search capabilities. It supports both RSS and Atom feeds with compression handling and provides an intuitive TUI interface.";
+    homepage = "https://github.com/bahdotsh/feedr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "feedr";
+  };
+})
