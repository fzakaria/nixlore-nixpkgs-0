From: "xdHampus" <16954508+xdHampus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jcmdshell: init at 0.1.0
Date: Tue, 04 Nov 2025 23:41:48 +0000
Message-ID: <458655.patch.be914b7cbc37@nixpkgs.nixlore.dev>
In-Reply-To: <458655@nixpkgs.nixlore.dev>
References: <458655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458655/commits/be914b7cbc376ded2e7ae7351e647d2f2517d2e8
X-GitHub-Login: xdHampus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jc/jcmdshell/package.nix | 51 +++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/jc/jcmdshell/package.nix

diff --git a/pkgs/by-name/jc/jcmdshell/package.nix b/pkgs/by-name/jc/jcmdshell/package.nix
new file mode 100644
index 000000000000..886ff87988d6
--- /dev/null
+++ b/pkgs/by-name/jc/jcmdshell/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  maven,
+  makeWrapper,
+  fetchFromGitHub,
+  jdk25,
+  runCommand,
+}:
+
+let
+  version = "0.1.0";
+in
+maven.buildMavenPackage {
+  pname = "jcmdshell";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "StackPancakes";
+    repo = "Jcmdshell";
+    rev = version;
+    hash = "sha256-nbLyi7w0frfAxy0sOrUz0pvl9ADh7bYogWi/dvJhlZ0=";
+  };
+
+  mvnHash = "sha256-J7Nkc4MMQm6h32h9/8ik0Tzv7EQkYJorCa23I0Z8xsY=";
+  mvnJdk = jdk25;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/jcmdshell
+    install -Dm644 target/Jcmdshell-fat.jar $out/share/jcmdshell/jcmdshell.jar
+
+    makeWrapper ${jdk25}/bin/java $out/bin/jcmdshell \
+      --add-flags "--enable-native-access=ALL-UNNAMED" \
+      --add-flags "-jar $out/share/jcmdshell/jcmdshell.jar"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Cross-platform command-line shell built in pure Java, designed around the WORE principle (Write Once, Run Everywhere)";
+    homepage = "https://github.com/StackPancakes/Jcmdshell";
+    changelog = "https://github.com/StackPancakes/Jcmdshell/releases/tag/${version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ xdhampus ];
+    mainProgram = "jcmdshell";
+    platforms = lib.platforms.all;
+  };
+}
