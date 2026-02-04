From: "Josh Godsiff" <josh.godsiff@corro.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] smithy-cli: init at version 1.67.0
Date: Wed, 04 Feb 2026 03:56:44 +0000
Message-ID: <486815.patch.12e0d78faf70@nixpkgs.nixlore.dev>
In-Reply-To: <486815@nixpkgs.nixlore.dev>
References: <486815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486815/commits/12e0d78faf7090d779b7f5f5f93b1d1dc887ebd7
X-GitHub-Login: joshgodsiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smithy-cli/package.nix | 74 ++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/sm/smithy-cli/package.nix

diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
new file mode 100644
index 000000000000..0209ba2847fc
--- /dev/null
+++ b/pkgs/by-name/sm/smithy-cli/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  jdk17,
+}:
+
+let
+  version = "1.67.0";
+
+  sources = {
+    x86_64-linux = {
+      platform = "linux-x86_64";
+      hash = "sha256-/qCxXC4uUfg10R5MeR7DrvUvAeTPJRt8z47SsAjN424=";
+    };
+    aarch64-linux = {
+      platform = "linux-aarch64";
+      hash = "sha256-8nat7tp9extvAU0VWIKQ88SGJC/lbt0G0NlIveteh1o=";
+    };
+    x86_64-darwin = {
+      platform = "darwin-x86_64";
+      hash = "sha256-K6v0o7xkRevwz47Y0PhQhFemzXvOp7Y0ggMRY9kS+iw=";
+    };
+    aarch64-darwin = {
+      platform = "darwin-aarch64";
+      hash = "sha256-XPFkVPpQjt2f6ifZxGbSTtmAltWpWdqPWlEkijvLio4=";
+    };
+  };
+
+  source =
+    sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+in
+stdenvNoCC.mkDerivation {
+  pname = "smithy-cli";
+  inherit version;
+
+  src = fetchzip {
+    url = "https://github.com/smithy-lang/smithy/releases/download/${version}/smithy-cli-${source.platform}.zip";
+    hash = source.hash;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib
+
+    # Copy the launcher script
+    cp bin/smithy $out/bin/smithy
+    chmod +x $out/bin/smithy
+
+    # Copy lib directory (contains JARs and bundled JRE)
+    cp -r lib/* $out/lib/
+
+    # Replace the bundled java with system java
+    ln -sf ${jdk17}/bin/java $out/bin/java
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "CLI for the Smithy interface definition language (IDL)";
+    homepage = "https://smithy.io/";
+    changelog = "https://github.com/smithy-lang/smithy/releases/tag/${version}";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.asl20;
+    mainProgram = "smithy";
+    maintainers = [ ];
+    platforms = lib.attrNames sources;
+  };
+}
