From: "Arthur Ficial" <arti.ficial@fullstackoptimization.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apfel-ai: init at 1.0.1
Date: Tue, 14 Apr 2026 20:34:38 +0000
Message-ID: <510089.patch.43a14ec776db@nixpkgs.nixlore.dev>
In-Reply-To: <510089@nixpkgs.nixlore.dev>
References: <510089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510089/commits/43a14ec776db0b52cb686bf437d0eaeb50b950a7
X-GitHub-Login: Arthur-Ficial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apfel exposes Apple's on-device FoundationModels LLM as a UNIX tool,
an OpenAI-compatible HTTP server (drop-in replacement for
http://localhost:11434/v1), and an interactive command-line chat. All
inference is 100% on-device; no cloud, no API keys, no network.

Packaged under the name "apfel-ai" because the nixpkgs attribute "apfel"
is already occupied by the unrelated scarrazza/apfel physics PDF
Evolution Library.

This derivation installs the official pre-built release binary. Building
from source would require the macOS 26 SDK (for FoundationModels) and
Apple Silicon at build time, neither of which the nixpkgs darwin stdenv
currently supports. The upstream release binary is published by the
maintainer and its provenance is declared via sourceProvenance.

Runtime requirements (enforced at runtime, not build time):
  - macOS 26 "Tahoe" or later
  - Apple Silicon (aarch64-darwin)
  - Apple Intelligence enabled
  - Siri language matches device language
---
 maintainers/maintainer-list.nix      |  6 +++
 pkgs/by-name/ap/apfel-ai/package.nix | 62 ++++++++++++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ap/apfel-ai/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 410e5fe28876..4389db613283 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2293,6 +2293,12 @@
     githubId = 3965744;
     name = "Arthur Lee";
   };
+  arthur-ficial = {
+    email = "arti.ficial@fullstackoptimization.com";
+    github = "Arthur-Ficial";
+    githubId = 258112064;
+    name = "Arthur Ficial";
+  };
   arthurteisseire = {
     email = "arthurteisseire33@gmail.com";
     github = "arthurteisseire";
diff --git a/pkgs/by-name/ap/apfel-ai/package.nix b/pkgs/by-name/ap/apfel-ai/package.nix
new file mode 100644
index 000000000000..c26008122680
--- /dev/null
+++ b/pkgs/by-name/ap/apfel-ai/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "apfel-ai";
+  version = "1.0.1";
+
+  src = fetchurl {
+    url = "https://github.com/Arthur-Ficial/apfel/releases/download/v${finalAttrs.version}/apfel-${finalAttrs.version}-arm64-macos.tar.gz";
+    hash = "sha256-xxPTFpaQ9/CQLyMKy30yUaTIvO7A6ml8tZGlV4L+CGg=";
+  };
+
+  sourceRoot = ".";
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 apfel $out/bin/apfel
+    runHook postInstall
+  '';
+
+  # The binary is self-contained (static Swift runtime + system frameworks)
+  # so no fixup is needed beyond the default install-name handling.
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "On-device LLM CLI using Apple FoundationModels (distinct from the 'apfel' physics library)";
+    longDescription = ''
+      apfel exposes Apple's on-device FoundationModels LLM as a UNIX tool,
+      an OpenAI-compatible HTTP server (drop-in replacement for
+      http://localhost:11434/v1), and an interactive command-line chat.
+
+      100% on-device - no cloud, no API keys, no network for inference.
+
+      Runtime requirements (Nix cannot enforce these at build time):
+        * macOS 26 "Tahoe" or later
+        * Apple Silicon (aarch64-darwin)
+        * Apple Intelligence enabled in System Settings -> Apple Intelligence & Siri
+        * Siri language matching device language
+
+      This derivation installs the official pre-built release binary from
+      GitHub because apfel links against Apple's FoundationModels system
+      framework, which requires the macOS 26 SDK and Apple Silicon at
+      build time. Building from source in the nixpkgs darwin stdenv is
+      not currently supported.
+    '';
+    homepage = "https://github.com/Arthur-Ficial/apfel";
+    changelog = "https://github.com/Arthur-Ficial/apfel/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ arthur-ficial ];
+    platforms = [ "aarch64-darwin" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "apfel";
+  };
+})
