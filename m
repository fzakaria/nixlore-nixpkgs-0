From: "gotha" <h.georgiev@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smithy-cli: 1.61.0
Date: Tue, 16 Sep 2025 18:17:05 +0000
Message-ID: <443536.patch.499a50a93af7@nixpkgs.nixlore.dev>
In-Reply-To: <443536@nixpkgs.nixlore.dev>
References: <443536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443536/commits/499a50a93af79120e58ef48d64122e0eeae2fa40
X-GitHub-Login: gotha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  6 ++
 pkgs/by-name/sm/smithy-cli/package.nix | 87 ++++++++++++++++++++++++++
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/sm/smithy-cli/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b1cae7ea481a..54999b52493c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9492,6 +9492,12 @@
     githubId = 105204;
     name = "Godefroid Chapelle";
   };
+  gotha = {
+    email = "h.georgiev@hotmail.com";
+    github = "gotha";
+    githubId = 522391;
+    name = "Hristo Georgiev";
+  };
   govanify = {
     name = "Gauvain 'GovanifY' Roussel-Tarbouriech";
     email = "gauvain@govanify.com";
diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
new file mode 100644
index 000000000000..cd8f85742b01
--- /dev/null
+++ b/pkgs/by-name/sm/smithy-cli/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  makeWrapper,
+  jdk17_headless,
+}:
+
+stdenvNoCC.mkDerivation (
+  finalAttrs:
+  let
+    version = "1.61.0";
+    downloadBaseUrl = "https://github.com/smithy-lang/smithy/releases/download/${version}";
+    assets = {
+      "x86_64-linux" = {
+        url = "${downloadBaseUrl}/smithy-cli-linux-x86_64.zip";
+        hash = "sha256-535m0qmju+PvLlZm+XclcgG9eIj1uEmZupxMAjOnpAg=";
+      };
+      "aarch64-linux" = {
+        url = "${downloadBaseUrl}/smithy-cli-linux-aarch64.zip";
+        hash = "sha256-MbrwaUN9PPpVe8QZw5oN1Gp1BIEQSYYhsgrWgMNkGwE=";
+      };
+      "x86_64-darwin" = {
+        url = "${downloadBaseUrl}/smithy-cli-darwin-x86_64.zip";
+        hash = "sha256-va21jZm7/R54VCyxJxMhh+ppUhYRZ1PEl8PMVtnlS58=";
+      };
+      "aarch64-darwin" = {
+        url = "${downloadBaseUrl}/smithy-cli-darwin-aarch64.zip";
+        hash = "sha256-R9SGzJvCZx0SnQqua+u+LbMIOwMxn6u2ylWc//xC9Sc=";
+      };
+    };
+
+    sys = stdenvNoCC.hostPlatform.system;
+    asset = assets.${sys} or (throw "smithy-cli: unsupported system ${sys}");
+  in
+  {
+    pname = "smithy-cli";
+    inherit version;
+
+    src = fetchzip {
+      inherit (asset) url hash;
+      stripRoot = true;
+    };
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/libexec/smithy/bin
+      install -Dm555 bin/smithy -t $out/libexec/smithy/bin
+
+      mkdir -p $out/libexec/smithy/lib
+      cp -r ./lib/* $out/libexec/smithy/lib
+
+      # make sure we use nix's java
+      substituteInPlace $out/libexec/smithy/bin/smithy \
+        --replace 'JAVACMD="$JAVA_HOME/bin/java"' 'JAVACMD="java"'
+
+      makeWrapper $out/libexec/smithy/bin/smithy $out/bin/smithy \
+        --set SMITHY_HOME $out/libexec/smithy \
+        --prefix PATH : ${lib.makeBinPath [ jdk17_headless ]}
+
+      runHook postInstall
+    '';
+
+    doInstallCheck = true;
+    installCheckPhase = ''
+      $out/bin/smithy --version >/dev/null
+    '';
+
+    meta = with lib; {
+      description = "Command-line interface for the Smithy IDL and tooling";
+      homepage = "https://github.com/smithy-lang/smithy";
+      license = licenses.asl20;
+      maintainers = with maintainers; [ gotha ];
+      platforms = [
+        "x86_64-linux"
+        "aarch64-linux"
+        "x86_64-darwin"
+        "aarch64-darwin"
+      ];
+      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+      mainProgram = "smithy";
+    };
+  }
+)
