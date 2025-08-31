From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] junixsocket-common: init at 2.10.1
Date: Sun, 31 Aug 2025 11:40:39 +0000
Message-ID: <438867.patch.dcda8b860020@nixpkgs.nixlore.dev>
In-Reply-To: <438867@nixpkgs.nixlore.dev>
References: <438867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438867/commits/dcda8b86002020e55692d5708398d2caf294ac96
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 67f0915d2b53b6b3285f0e51c91514b4474f4693)
---
 pkgs/by-name/ju/junixsocket-common/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/ju/junixsocket-common/package.nix

diff --git a/pkgs/by-name/ju/junixsocket-common/package.nix b/pkgs/by-name/ju/junixsocket-common/package.nix
new file mode 100644
index 000000000000..b1df42ca3104
--- /dev/null
+++ b/pkgs/by-name/ju/junixsocket-common/package.nix
@@ -0,0 +1,18 @@
+{
+  fetchMavenArtifact,
+  lib,
+}:
+
+fetchMavenArtifact {
+  groupId = "com.kohlschutter.junixsocket";
+  artifactId = "junixsocket-common";
+  version = "2.10.1";
+  hash = "sha256-GeX3YVrSKT81Mrw/mRsxOWwRYYNOidmmqgx975OcZyk=";
+  meta = {
+    homepage = "https://kohlschutter.github.io/junixsocket/";
+    description = "Java/JNI library that allows the use of Unix Domain Sockets (AF_UNIX sockets) and other socket types, such as AF_TIPC and AF_VSOCK, from Java, using the standard Socket API";
+    license = lib.licenses.asl20;
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    maintainers = [ lib.maintainers.vog ];
+  };
+}
