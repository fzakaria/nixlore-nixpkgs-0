From: "rezadoz" <rezadoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-alias-browser: init at 0.1.1
Date: Sat, 05 Dec 2026 03:28:25 +0000
Message-ID: <597781.patch.3dbf9b2e17bd@nixpkgs.nixlore.dev>
In-Reply-To: <597781@nixpkgs.nixlore.dev>
References: <597781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597781/commits/3dbf9b2e17bd8d007f334e3dc4e4f95986eafd72
X-GitHub-Login: rezadoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (Claude Opus 5.5)
---
 pkgs/by-name/ni/nix-alias-browser/package.nix | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-alias-browser/package.nix

diff --git a/pkgs/by-name/ni/nix-alias-browser/package.nix b/pkgs/by-name/ni/nix-alias-browser/package.nix
new file mode 100644
index 000000000000..a8c33e7144eb
--- /dev/null
+++ b/pkgs/by-name/ni/nix-alias-browser/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "nix-alias-browser";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "rezadoz";
+    repo = "nix-alias-browser";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k1Ij9xfxTlN5UvOF2mOa3iG6/sNHzQK5hyZgptO++m0=";
+  };
+
+  vendorHash = "sha256-By+dEBQld/S9XXdrKqZJbN5XQwB/yoo/byjBZcbcMRY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Searchable TUI for the shell aliases in your NixOS and Home Manager config";
+    homepage = "https://github.com/rezadoz/nix-alias-browser";
+    changelog = "https://github.com/rezadoz/nix-alias-browser/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rezadoz ];
+    mainProgram = "nix-alias-browser";
+    platforms = lib.platforms.unix;
+  };
+})
