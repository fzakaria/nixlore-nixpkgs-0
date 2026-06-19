From: "Matthew Wilding" <mbwilding@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dtctl: init at 0.30.3
Date: Fri, 19 Jun 2026 09:03:12 +0000
Message-ID: <533232.patch.c74a84249fd0@nixpkgs.nixlore.dev>
In-Reply-To: <533232@nixpkgs.nixlore.dev>
References: <533232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533232/commits/c74a84249fd080134ff443d1e95009959969bd13
X-GitHub-Login: mbwilding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (claude-sonnet-4.6)
---
 pkgs/by-name/dt/dtctl/package.nix | 79 +++++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/dt/dtctl/package.nix

diff --git a/pkgs/by-name/dt/dtctl/package.nix b/pkgs/by-name/dt/dtctl/package.nix
new file mode 100644
index 000000000000..243c8f05f0eb
--- /dev/null
+++ b/pkgs/by-name/dt/dtctl/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  testers,
+}:
+
+let
+  version = "0.30.3";
+
+  sources = {
+    "x86_64-linux" = {
+      url = "https://github.com/dynatrace-oss/dtctl/releases/download/v${version}/dtctl_${version}_linux_amd64.tar.gz";
+      hash = "sha256-Mg66uvyYnzm32hQS3Sxm3J5Hi3lG7w95HgoT5IhPrx8=";
+    };
+    "aarch64-linux" = {
+      url = "https://github.com/dynatrace-oss/dtctl/releases/download/v${version}/dtctl_${version}_linux_arm64.tar.gz";
+      hash = "sha256-GfhYRwIIYpvganlp/sQ7ATc130yvepVDnfUkG1iDM5I=";
+    };
+    "x86_64-darwin" = {
+      url = "https://github.com/dynatrace-oss/dtctl/releases/download/v${version}/dtctl_${version}_darwin_amd64.tar.gz";
+      hash = "sha256-FHpCfjhoLdbYmn5g43x4mffWshChXXhqdutg4CvLybk=";
+    };
+    "aarch64-darwin" = {
+      url = "https://github.com/dynatrace-oss/dtctl/releases/download/v${version}/dtctl_${version}_darwin_arm64.tar.gz";
+      hash = "sha256-PpMFacjzcQKUlc+LrYJxra5wXyV4qNGAMleC2QhmgHg=";
+    };
+  };
+
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dtctl";
+  version = version;
+
+  src = fetchurl {
+    inherit (source) url hash;
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  sourceRoot = ".";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 dtctl $out/bin/dtctl
+    wrapProgram $out/bin/dtctl \
+      --set DTCTL_TOKEN_STORAGE file
+    install -Dm644 completions/dtctl.bash $out/share/bash-completion/completions/dtctl
+    install -Dm644 completions/dtctl.fish $out/share/fish/vendor_completions.d/dtctl.fish
+    install -Dm644 completions/dtctl.zsh $out/share/zsh/site-functions/_dtctl
+    runHook postInstall
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "dtctl version";
+  };
+
+  meta = {
+    description = "CLI for the Dynatrace platform";
+    homepage = "https://github.com/dynatrace-oss/dtctl";
+    downloadPage = "https://github.com/dynatrace-oss/dtctl/releases";
+    license = lib.licenses.asl20;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ mbwilding ];
+    platforms = builtins.attrNames sources;
+    mainProgram = "dtctl";
+  };
+})
