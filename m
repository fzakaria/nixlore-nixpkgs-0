From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/45] libmatthew_java: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 16:36:58 +0000
Message-ID: <492165.patch.e9e5e4796ec9@nixpkgs.nixlore.dev>
In-Reply-To: <492165@nixpkgs.nixlore.dev>
References: <492165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492165/commits/e9e5e4796ec99aed0ad873dbcd6773693fc838cc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmatthew_java/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmatthew_java/package.nix b/pkgs/by-name/li/libmatthew_java/package.nix
index c11ae7a4a681..a6ad4e205932 100644
--- a/pkgs/by-name/li/libmatthew_java/package.nix
+++ b/pkgs/by-name/li/libmatthew_java/package.nix
@@ -15,8 +15,12 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://src.fedoraproject.org/repo/pkgs/libmatthew-java/libmatthew-java-${finalAttrs.version}.tar.gz/8455b8751083ce25c99c2840609271f5/libmatthew-java-${finalAttrs.version}.tar.gz";
     sha256 = "1yldkhsdzm0a41a0i881bin2jklhp85y3ah245jd6fz3npcx7l85";
   };
-  JAVA_HOME = jdk;
-  PREFIX = "\${out}";
+
+  env = {
+    JAVA_HOME = jdk;
+    PREFIX = "\${out}";
+  };
+
   buildInputs = [ jdk ];
 
   meta = {
