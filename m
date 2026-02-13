From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/25] dbus_java: move env variable(s) into env for structuredAttrs
Date: Fri, 13 Feb 2026 11:02:04 +0000
Message-ID: <490081.patch.df9f5c525972@nixpkgs.nixlore.dev>
In-Reply-To: <490081@nixpkgs.nixlore.dev>
References: <490081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490081/commits/df9f5c5259729da92eb748b1d8e19764969f43e2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus_java/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/db/dbus_java/package.nix b/pkgs/by-name/db/dbus_java/package.nix
index ef558cba2a29..ac48e9a32479 100644
--- a/pkgs/by-name/db/dbus_java/package.nix
+++ b/pkgs/by-name/db/dbus_java/package.nix
@@ -15,11 +15,14 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://dbus.freedesktop.org/releases/dbus-java/dbus-java-${finalAttrs.version}.tar.gz";
     sha256 = "0cyaxd8x6sxmi6pklkkx45j311a6w51fxl4jc5j3inc4cailwh5y";
   };
-  JAVA_HOME = jdk8;
-  JAVA = "${jdk8}/bin/java";
-  PREFIX = "\${out}";
-  JAVAUNIXLIBDIR = "${libmatthew_java}/lib/jni";
-  JAVAUNIXJARDIR = "${libmatthew_java}/share/java";
+
+  env = {
+    JAVA_HOME = jdk8;
+    JAVA = "${jdk8}/bin/java";
+    PREFIX = "\${out}";
+    JAVAUNIXLIBDIR = "${libmatthew_java}/lib/jni";
+    JAVAUNIXJARDIR = "${libmatthew_java}/share/java";
+  };
   buildInputs = [
     gettext
     jdk8
