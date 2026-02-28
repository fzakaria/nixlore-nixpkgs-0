From: "of-the-stars" <stellae.incaelis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obsidian-headless: init at 0.0.3
Date: Sat, 28 Feb 2026 19:41:47 +0000
Message-ID: <495287.patch.fc5d462b182c@nixpkgs.nixlore.dev>
In-Reply-To: <495287@nixpkgs.nixlore.dev>
References: <495287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495287/commits/fc5d462b182c04fec6e6a167e2a1e1e5ed047bbe
X-GitHub-Login: of-the-stars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian-headless/package.nix | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ob/obsidian-headless/package.nix

diff --git a/pkgs/by-name/ob/obsidian-headless/package.nix b/pkgs/by-name/ob/obsidian-headless/package.nix
new file mode 100644
index 000000000000..b0ecddab1cd9
--- /dev/null
+++ b/pkgs/by-name/ob/obsidian-headless/package.nix
@@ -0,0 +1,41 @@
+{
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  lib,
+  nodejs,
+  pnpm,
+  pnpmConfigHook,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obsidian-headless";
+  version = "0.0.3";
+
+  src = fetchFromGitHub {
+    owner = "obsidianmd";
+    repo = "obsidian-headless";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b69b55e9261d05fb7c4c0ec82f6dc2b6af81b359";
+  };
+
+  nativeBuildInputs = [
+    nodejs # in case scripts are run outside of a pnpm call
+    pnpmConfigHook
+    pnpm # At least required by pnpmConfigHook, if not other (custom) phases
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 3;
+    hash = "sha256-b69b55e9261d05fb7c4c0ec82f6dc2b6af81b359";
+  };
+
+  meta = {
+    description = "Headless client for Obsidian Sync. Sync your vaults from the command line without the desktop app. ";
+    homepage = "https://obsidian.md/sync";
+    license = lib.licenses.unfree;
+    mainProgram = "ob";
+    maintainers = with lib.maintainers; [ of-the-stars ];
+  };
+})
