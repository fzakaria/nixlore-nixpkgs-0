From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tjq: init at 0.0.1
Date: Wed, 09 Sep 2026 21:03:28 +0000
Message-ID: <561730.patch.07da67195b1a@nixpkgs.nixlore.dev>
In-Reply-To: <561730@nixpkgs.nixlore.dev>
References: <561730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561730/commits/07da67195b1a3df66025837589a03b50a0adcdef
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/tj/tjq/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/tj/tjq/package.nix

diff --git a/pkgs/by-name/tj/tjq/package.nix b/pkgs/by-name/tj/tjq/package.nix
new file mode 100644
index 000000000000..effdd5611643
--- /dev/null
+++ b/pkgs/by-name/tj/tjq/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tjq";
+  version = "0.0.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "alpaylan";
+    repo = "tjq";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-O2Uell85xd9+WJYgB7zEI3mPxaAcUlsoXh6UGvTXZhs=";
+  };
+
+  cargoHash = "sha256-T6wuYWv6l8w5rRtdWs0DWi61j8aDbXMwtv9nQvlC7CM=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Giving types to jq";
+    homepage = "https://github.com/alpaylan/tjq";
+    changelog = "https://github.com/alpaylan/tjq/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "tjq";
+  };
+})
