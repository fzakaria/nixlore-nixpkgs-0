From: "Vitor Pavan" <vipavani@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave-search-cli: init at 1.2.0
Date: Mon, 30 Mar 2026 13:59:07 +0000
Message-ID: <505010.patch.fa23b0fe540f@nixpkgs.nixlore.dev>
In-Reply-To: <505010@nixpkgs.nixlore.dev>
References: <505010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505010/commits/fa23b0fe540fe707829fb1390b9265718094e058
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brave-search-cli/package.nix | 32 ++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/br/brave-search-cli/package.nix

diff --git a/pkgs/by-name/br/brave-search-cli/package.nix b/pkgs/by-name/br/brave-search-cli/package.nix
new file mode 100644
index 000000000000..01036e4d57c4
--- /dev/null
+++ b/pkgs/by-name/br/brave-search-cli/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "brave-search-cli";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "brave";
+    repo = "brave-search-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wcZwgCPqIy+AVxpqcCI8rOyUOWXb7aYSsHJDS2pfpnE=";
+  };
+
+  cargoHash = "sha256-qIBepW7I5meLX9V3yEq6zoIRaZWD3CVjyrN8zpTAbR0=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for the Brave Search API with support for web, news, images, and AI answer endpoints";
+    homepage = "https://github.com/brave/brave-search-cli";
+    changelog = "https://github.com/brave/brave-search-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ vitorpavani ];
+    mainProgram = "bx";
+    platforms = lib.platforms.all;
+  };
+})
