From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfire: init at 5.0.2
Date: Tue, 14 Oct 2025 04:55:06 +0000
Message-ID: <451865.patch.0f5a6abff280@nixpkgs.nixlore.dev>
In-Reply-To: <451865@nixpkgs.nixlore.dev>
References: <451865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451865/commits/0f5a6abff2803b1cc812481b68ba0055930aee4b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://github.com/igniterealtime/Openfire

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/op/openfire/package.nix | 57 ++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/op/openfire/package.nix

diff --git a/pkgs/by-name/op/openfire/package.nix b/pkgs/by-name/op/openfire/package.nix
new file mode 100644
index 000000000000..605eca0caca6
--- /dev/null
+++ b/pkgs/by-name/op/openfire/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  maven,
+  fetchFromGitHub,
+  jdk_headless,
+  makeWrapper,
+}:
+maven.buildMavenPackage rec {
+  pname = "openfire";
+  version = "5.0.2";
+
+  src = fetchFromGitHub {
+    owner = "igniterealtime";
+    repo = "Openfire";
+    tag = "v${version}";
+    hash = "sha256-VwHDujd3A2f1MtLnbmg6Zp9ITKumg7idQ2RC+gioErU=";
+  };
+
+  mvnJdk = jdk_headless;
+  mvnHash = "sha256-chUGNP0h9Qpxa3Rfc7awHY3BtLsi0S/Ps3T7p4/QiGs=";
+
+  # some deps require internet for tests
+  mvnParameters = "-Dmaven.test.skip";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,opt}
+
+    cp -R ./distribution/target/distribution-base/* $out/opt
+    ln -s $out/opt/lib $out/lib
+
+    for file in openfire.sh openfirectl; do
+      wrapProgram $out/opt/bin/$file \
+        --set JAVA_HOME ${jdk_headless.home}
+
+      install -Dm555 $out/opt/bin/$file -t $out/bin
+    done
+
+    # Used to determine if the Openfire state directory needs updating
+    echo ${version} > $out/opt/version
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "XMPP server licensed under the Open Source Apache License";
+    homepage = "https://github.com/igniterealtime/Openfire";
+    changelog = "https://github.com/igniterealtime/Openfire/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "openfire";
+  };
+}
