From: "2youg1" <L2youg1@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sprawling: init at 0.0.9-Alpha-261004
Date: Mon, 05 Oct 2026 12:35:51 +0000
Message-ID: <570496.patch.dd6431614982@nixpkgs.nixlore.dev>
In-Reply-To: <570496@nixpkgs.nixlore.dev>
References: <570496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570496/commits/dd6431614982c3eeb359aba602081b8729458f95
X-GitHub-Login: 2youg1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the upstream static Linux musl archive, including the embedded browser client, skills and license. Declare binary provenance and retain Alpha tags in the generic updater. The upstream source flake separately builds the full application with its declared Rust and Bun locks.
---
 pkgs/by-name/sp/sprawling/package.nix | 56 +++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/sp/sprawling/package.nix

diff --git a/pkgs/by-name/sp/sprawling/package.nix b/pkgs/by-name/sp/sprawling/package.nix
new file mode 100644
index 000000000000..0f8a630d24c5
--- /dev/null
+++ b/pkgs/by-name/sp/sprawling/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  nix-update-script,
+  testers,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "sprawling";
+  version = "0.0.9-Alpha-261004";
+
+  src = fetchurl {
+    url = "https://github.com/2youg1/sprawling-agents/releases/download/v${finalAttrs.version}/sprawling-${finalAttrs.passthru.applicationVersion}-x86_64-unknown-linux-musl.zip";
+    hash = "sha256-ta65E7OL/Ve97EgxchQ08LaRRPTiE4vquxhp9nGMQGw=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 sprawling "$out/bin/sprawling"
+    mkdir -p "$out/${finalAttrs.passthru.resourceDir}"
+    cp -R skills "$out/${finalAttrs.passthru.resourceDir}/skills"
+    install -Dm644 LICENSE "$out/share/doc/${finalAttrs.pname}/LICENSE"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    applicationVersion = lib.concatStringsSep "." (lib.take 3 (lib.versions.splitVersion finalAttrs.version));
+    resourceDir = "share/${finalAttrs.pname}";
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=unstable" ];
+    };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "sprawling status";
+      version = finalAttrs.passthru.applicationVersion;
+    };
+  };
+
+  meta = {
+    description = "Local multi-agent harness with a browser client and append-only ledger";
+    homepage = "https://github.com/2youg1/sprawling-agents";
+    license = lib.licenses.mpl20;
+    mainProgram = "sprawling";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ lib.maintainers._2youg1 ];
+  };
+})
