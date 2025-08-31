From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] junixsocket-native-common: init at 2.10.1
Date: Sun, 31 Aug 2025 11:40:40 +0000
Message-ID: <438867.patch.c35264d4d18a@nixpkgs.nixlore.dev>
In-Reply-To: <438867@nixpkgs.nixlore.dev>
References: <438867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438867/commits/c35264d4d18a5ef0b6424406bbb069e9723cf45c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 72427e253359bfcd4474fbcb0b5d725c5d61555c)
---
 .../ju/junixsocket-native-common/package.nix     | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/ju/junixsocket-native-common/package.nix

diff --git a/pkgs/by-name/ju/junixsocket-native-common/package.nix b/pkgs/by-name/ju/junixsocket-native-common/package.nix
new file mode 100644
index 000000000000..e28c1f3709c5
--- /dev/null
+++ b/pkgs/by-name/ju/junixsocket-native-common/package.nix
@@ -0,0 +1,16 @@
+{
+  fetchMavenArtifact,
+  junixsocket-common,
+  lib,
+}:
+
+fetchMavenArtifact {
+  groupId = "com.kohlschutter.junixsocket";
+  artifactId = "junixsocket-native-common";
+  inherit (junixsocket-common) version;
+  hash = "sha256-ASbOC68c61de9ReAfU0rFLnzLwYYAgThLsc6tKdyVno=";
+  meta = junixsocket-common.meta // {
+    description = "Binaries of the native JNI library for junixsocket for common platforms";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
