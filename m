From: "KristijanZic" <kristijan.zic@10x.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-speed-cli: init at 1.0.8
Date: Sat, 29 Aug 2026 23:06:32 +0000
Message-ID: <557843.patch.eeab8743aa0b@nixpkgs.nixlore.dev>
In-Reply-To: <557843@nixpkgs.nixlore.dev>
References: <557843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557843/commits/eeab8743aa0bcd5d2f336e1d1a5928740bab4e64
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: onelocked <180497738+onelocked@users.noreply.github.com>
---
 .../cl/cloudflare-speed-cli/package.nix       | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloudflare-speed-cli/package.nix

diff --git a/pkgs/by-name/cl/cloudflare-speed-cli/package.nix b/pkgs/by-name/cl/cloudflare-speed-cli/package.nix
new file mode 100644
index 000000000000..b2347c80fc97
--- /dev/null
+++ b/pkgs/by-name/cl/cloudflare-speed-cli/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cloudflare-speed-cli";
+  version = "1.0.8";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kavehtehrani";
+    repo = "cloudflare-speed-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zEnl8Xd23RzRzV2VhUUfMPubhT3SnvBpwDo4oNV/x98=";
+  };
+
+  cargoHash = "sha256-2kVzz86g+ctoHSpllB2n+jf1izSgixG0yaUtxWqYXCE=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "cloudflare-speed-cli";
+    description = "CLI for internet speed test via cloudflare";
+    longDescription = ''
+      A CLI tool that displays network speed test results from
+      Cloudflare's speed test service in a TUI interface.
+    '';
+    homepage = "https://github.com/kavehtehrani/cloudflare-speed-cli";
+    downloadPage = "https://github.com/kavehtehrani/cloudflare-speed-cli/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/kavehtehrani/cloudflare-speed-cli/commits/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    identifiers = {
+      cpeParts = lib.meta.cpeFullVersionWithVendor "kavehtehrani" finalAttrs.version;
+      purlParts = {
+        type = "github";
+        namespace = "kavehtehrani";
+        name = "cloudflare-speed-cli";
+        version = finalAttrs.version;
+      };
+    };
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ KristijanZic ];
+  };
+})
