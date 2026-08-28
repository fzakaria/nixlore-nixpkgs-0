From: "Brandon Bennett" <brandon@brbe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atlas-bin: init at 1.3.2
Date: Fri, 28 Aug 2026 21:38:15 +0000
Message-ID: <557522.patch.ccad7d144b3e@nixpkgs.nixlore.dev>
In-Reply-To: <557522@nixpkgs.nixlore.dev>
References: <557522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557522/commits/ccad7d144b3e03d6f201997ca5cf51711398b805
X-GitHub-Login: nemith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Atlas's official binary distribution, which includes proprietary
features and drivers not available in the Apache-2.0 community build.

https://atlasgo.io/community-edition

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/at/atlas-bin/package.nix | 78 +++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/at/atlas-bin/package.nix

diff --git a/pkgs/by-name/at/atlas-bin/package.nix b/pkgs/by-name/at/atlas-bin/package.nix
new file mode 100644
index 000000000000..eff80daef2fe
--- /dev/null
+++ b/pkgs/by-name/at/atlas-bin/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  installShellFiles,
+  testers,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "atlas-bin";
+  version = "1.3.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src =
+    finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+
+  dontUnpack = true;
+  dontStrip = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 "$src" "$out/bin/atlas"
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+    installShellCompletion --cmd atlas \
+      --bash <($out/bin/atlas completion bash) \
+      --fish <($out/bin/atlas completion fish) \
+      --zsh <($out/bin/atlas completion zsh)
+  '';
+
+  passthru = {
+    sources = {
+      x86_64-linux = fetchurl {
+        url = "https://atlasbinaries.com/atlas/atlas-linux-amd64-v${finalAttrs.version}";
+        hash = "sha256-l1XVRIbffuyL4zet7HZE3yxXJldWYIyfCz6al5Sjx3Q=";
+      };
+      aarch64-linux = fetchurl {
+        url = "https://atlasbinaries.com/atlas/atlas-linux-arm64-v${finalAttrs.version}";
+        hash = "sha256-qco6375ivYYai5cmuhAFAGqNo5Y5HCF0Eh1LasdrZJA=";
+      };
+      x86_64-darwin = fetchurl {
+        url = "https://atlasbinaries.com/atlas/atlas-darwin-amd64-v${finalAttrs.version}";
+        hash = "sha256-Kvc3uc4uur8MOg4fFTvqedsOHDjlioXphbVZZm/u1mA=";
+      };
+      aarch64-darwin = fetchurl {
+        url = "https://atlasbinaries.com/atlas/atlas-darwin-arm64-v${finalAttrs.version}";
+        hash = "sha256-gVN1eBXTF4EFW7uX3R6lypgfReqPVfvJg9D0KXI+rlc=";
+      };
+    };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "atlas version";
+      version = "v${finalAttrs.version}";
+    };
+  };
+
+  meta = {
+    description = "Manage your database schema as code (official binary distribution)";
+    homepage = "https://atlasgo.io/";
+    changelog = "https://atlasgo.io/changelog";
+    license = {
+      fullName = "Atlas Master Subscription Agreement";
+      url = "https://ariga.io/legal/msa";
+      free = false;
+    };
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ nemith ];
+    mainProgram = "atlas";
+    platforms = builtins.attrNames finalAttrs.passthru.sources;
+  };
+})
