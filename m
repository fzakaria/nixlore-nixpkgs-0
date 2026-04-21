From: "Darwin D Wu" <darwin67@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inngest: init at 1.17.9
Date: Tue, 21 Apr 2026 07:08:40 +0000
Message-ID: <512002.patch.83add627a8cd@nixpkgs.nixlore.dev>
In-Reply-To: <512002@nixpkgs.nixlore.dev>
References: <512002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512002/commits/83add627a8cd04708ca36f39ca1106164bd89316
X-GitHub-Login: darwin67
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the Inngest CLI and dev server from upstream GitHub release
binaries.

Use the official per-platform release tarballs for x86_64-linux,
aarch64-linux, x86_64-darwin, and aarch64-darwin, with hashes taken
from the upstream checksums.txt manifest.

Add ```passthru.updateScript = nix-update-script { }``` so nixpkgs-update
can track future GitHub releases automatically.

Homepage: https://github.com/inngest/inngest
Release: https://github.com/inngest/inngest/releases/tag/v1.17.9
---
 pkgs/by-name/in/inngest/package.nix | 74 +++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/in/inngest/package.nix

diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
new file mode 100644
index 000000000000..a772036c043a
--- /dev/null
+++ b/pkgs/by-name/in/inngest/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  nix-update-script,
+}:
+
+let
+  sources = {
+    x86_64-linux = {
+      os = "linux";
+      arch = "amd64";
+      hash = "sha256-Vh9uCOBNzdKfZngrhupWjntWMJvNBzYg/sGPGaBoOeI=";
+    };
+    aarch64-linux = {
+      os = "linux";
+      arch = "arm64";
+      hash = "sha256-iM6sackbdmz6Sbge2Xjx8kNlZ6uyUToE2NiojlSn82s=";
+    };
+    x86_64-darwin = {
+      os = "darwin";
+      arch = "amd64";
+      hash = "sha256-9gbox1f9nABWf/KP7QIJDBqWk6VR+sosJuY7HmwHC9g=";
+    };
+    aarch64-darwin = {
+      os = "darwin";
+      arch = "arm64";
+      hash = "sha256-uk4e0/gOVEJFAr1Z2eVzCf8abR8IPHbYadQKmH5Y97w=";
+    };
+  };
+
+  source =
+    sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "inngest";
+  version = "1.17.9";
+
+  src = fetchurl {
+    url = "https://github.com/inngest/inngest/releases/download/v${finalAttrs.version}/inngest_${finalAttrs.version}_${source.os}_${source.arch}.tar.gz";
+    inherit (source) hash;
+  };
+
+  sourceRoot = ".";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 inngest $out/bin/inngest
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI and dev server for Inngest durable workflows";
+    homepage = "https://github.com/inngest/inngest";
+    changelog = "https://github.com/inngest/inngest/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.sspl;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "inngest";
+    platforms = lib.attrNames sources;
+    maintainers = [ ];
+  };
+})
