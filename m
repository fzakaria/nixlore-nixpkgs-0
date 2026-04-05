From: "Vrashabh Sontakke" <vrashabh@sontakke.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust-ui-cli: init at 0.3.12
Date: Sun, 05 Apr 2026 06:52:41 +0000
Message-ID: <506881.patch.95229dd61979@nixpkgs.nixlore.dev>
In-Reply-To: <506881@nixpkgs.nixlore.dev>
References: <506881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506881/commits/95229dd619790a56b4fe5c1d242c9c5c9beef9a0
X-GitHub-Login: Vrashabh-Sontakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-ui-cli/package.nix | 36 +++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ru/rust-ui-cli/package.nix

diff --git a/pkgs/by-name/ru/rust-ui-cli/package.nix b/pkgs/by-name/ru/rust-ui-cli/package.nix
new file mode 100644
index 000000000000..c77a277de0a2
--- /dev/null
+++ b/pkgs/by-name/ru/rust-ui-cli/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchCrate,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rust-ui-cli";
+  version = "0.3.12";
+
+  src = fetchCrate {
+    pname = "ui-cli";
+    inherit (finalAttrs) version;
+    hash = "sha256-z1XbZ4dU5pdFhhdUVKbfmcnPKuqYkwE4AivRks9t+fc=";
+  };
+
+  cargoHash = "sha256-CyYhfG5a8DBetIPA+C7X4ZfkxI9dfCqOP1jMd3TlD4o=";
+
+  # Integration tests make HTTP requests to the rust-ui registry
+  doCheck = false;
+
+  meta = {
+    description = "CLI to add rust-ui components to your Leptos project";
+    longDescription = ''
+      A command-line tool for the rust-ui component library. Provides commands
+      to initialise projects, browse and install components, diff installed
+      components against the registry, and start an MCP server for AI editor
+      integration (Claude Code, Cursor, VS Code).
+    '';
+    homepage = "https://rust-ui.com/docs/components/cli";
+    changelog = "https://github.com/rust-ui/ui/blob/main/crates/ui-cli/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vrashabh-sontakke ];
+    mainProgram = "ui";
+  };
+})
