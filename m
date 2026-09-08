From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brows: init at 0.13
Date: Tue, 08 Sep 2026 05:43:16 +0000
Message-ID: <561150.patch.ebf53e47a9e6@nixpkgs.nixlore.dev>
In-Reply-To: <561150@nixpkgs.nixlore.dev>
References: <561150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561150/commits/ebf53e47a9e61f9a10bfecdbb5c26a1bfe8b61d3
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brows/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/br/brows/package.nix

diff --git a/pkgs/by-name/br/brows/package.nix b/pkgs/by-name/br/brows/package.nix
new file mode 100644
index 000000000000..70173f14e0a0
--- /dev/null
+++ b/pkgs/by-name/br/brows/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "brows";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "rubysolo";
+    repo = "brows";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M31UiNh8PmE8lZH0u675iHkmW0nXqzz4+flrZO2r0lE=";
+  };
+
+  vendorHash = "sha256-m6kNEWr41BQd4TdsYWXWBaTJCxLBHQL6xVaThUOcCKM=";
+
+  ldflags = [
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  __structuredAttrs = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "CLI tool to browse GitHub releases";
+    mainProgram = "brows";
+    homepage = "https://github.com/rubysolo/brows";
+    changelog = "https://github.com/rubysolo/brows/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kangazero
+    ];
+  };
+})
