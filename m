From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ant-bootstrap: init at 1.10.15
Date: Sat, 16 May 2026 22:21:30 +0000
Message-ID: <521111.patch.4ee61c50973a@nixpkgs.nixlore.dev>
In-Reply-To: <521111@nixpkgs.nixlore.dev>
References: <521111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521111/commits/4ee61c50973a076c5521ee4277954973cb1e259b
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ant-bootstrap/package.nix | 53 +++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/an/ant-bootstrap/package.nix

diff --git a/pkgs/by-name/an/ant-bootstrap/package.nix b/pkgs/by-name/an/ant-bootstrap/package.nix
new file mode 100644
index 000000000000..1d015411a067
--- /dev/null
+++ b/pkgs/by-name/an/ant-bootstrap/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  jdk,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ant-bootstrap";
+  version = "1.10.15";
+
+  src = fetchurl {
+    url = "mirror://apache/ant/source/apache-ant-${finalAttrs.version}-src.tar.bz2";
+    hash = "sha256-WPU+khKoAFW/FOknicf1BCBqs1uLw5dfo7cocg2A79c=";
+  };
+
+  nativeBuildInputs = [
+    jdk
+    makeWrapper
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    sh bootstrap.sh
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/ant
+    cp -r bootstrap/* $out/share/ant/
+    rm -rf $out/share/ant/bin/*.bat
+
+    makeWrapper $out/share/ant/bin/ant $out/bin/ant \
+      --set ANT_HOME $out/share/ant \
+      --set JAVA_HOME ${jdk.home}
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://ant.apache.org/";
+    description = "Java-based build tool (bootstrapped from source)";
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.java ];
+    platforms = lib.platforms.all;
+    mainProgram = "ant";
+  };
+})
