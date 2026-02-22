From: "Sean Link" <sean.link@lightdeckdx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digital: add missing ieee libs
Date: Sun, 22 Feb 2026 01:55:02 +0000
Message-ID: <492918.patch.b08afa228b5a@nixpkgs.nixlore.dev>
In-Reply-To: <492918@nixpkgs.nixlore.dev>
References: <492918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492918/commits/b08afa228b5abeb1a2a06ee62fba57054d0019ff
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/digital/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/di/digital/package.nix b/pkgs/by-name/di/digital/package.nix
index 2695ff73e70c..676cb42771f0 100644
--- a/pkgs/by-name/di/digital/package.nix
+++ b/pkgs/by-name/di/digital/package.nix
@@ -68,6 +68,10 @@ maven.buildMavenPackage rec {
     classpath=$(find $mvnDeps/.m2 -name "*.jar" -printf ':%h/%f');
     install -Dm644 target/Digital.jar $out/share/java
 
+    # Install the lib folder containing 74xx series chips and other component libraries
+    # Digital.jar expects to find lib/ in the same directory as the jar file
+    cp -r src/main/dig/lib $out/share/java/
+
     makeWrapper ${jre}/bin/java $out/bin/${pname} \
       --add-flags "-classpath $out/share/java/${pname}-${version}.jar:''${classpath#:}" \
       --add-flags "-jar $out/share/java/Digital.jar"
