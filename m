From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jabref: generate truststore.jks from cacert
Date: Fri, 23 Oct 2026 11:09:59 +0000
Message-ID: <577763.patch.bc5739d29840@nixpkgs.nixlore.dev>
In-Reply-To: <577763@nixpkgs.nixlore.dev>
References: <577763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577763/commits/bc5739d29840b1a625dbe557acfb1a512737ebee
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ja/jabref/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ja/jabref/package.nix b/pkgs/by-name/ja/jabref/package.nix
index e057cfec615a..df43aaddc740 100644
--- a/pkgs/by-name/ja/jabref/package.nix
+++ b/pkgs/by-name/ja/jabref/package.nix
@@ -9,6 +9,8 @@
   unzip,
   zip,
   xdg-utils,
+  cacert,
+  jre-generate-cacerts,
   gtk3,
   jdk25,
   openjfx25,
@@ -104,6 +106,13 @@ stdenv.mkDerivation rec {
 
     sed -i -e '/setOutputRedirector/d' src/main/java/org/jabref/logic/search/PostgreServer.java
 
+    # JabRef copies this truststore to the user's data dir and trusts it in addition to the JRE's
+    pushd src/main/resources/ssl
+    rm truststore.jks
+    ${jre-generate-cacerts} ${jdk}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
+    mv cacerts truststore.jks
+    popd
+
     popd
   '';
 
