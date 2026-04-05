From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rsyslog-light: migrate overrides to by-name
Date: Sun, 05 Apr 2026 13:27:52 +0000
Message-ID: <506949.patch.4a418efe561f@nixpkgs.nixlore.dev>
In-Reply-To: <506949@nixpkgs.nixlore.dev>
References: <506949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506949/commits/4a418efe561f6950396b342f31bb286d73049fb4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsyslog-light/package.nix | 30 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           | 27 --------------------
 2 files changed, 30 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/rs/rsyslog-light/package.nix

diff --git a/pkgs/by-name/rs/rsyslog-light/package.nix b/pkgs/by-name/rs/rsyslog-light/package.nix
new file mode 100644
index 000000000000..1a0aab3a1036
--- /dev/null
+++ b/pkgs/by-name/rs/rsyslog-light/package.nix
@@ -0,0 +1,30 @@
+{
+  rsyslog,
+}:
+
+rsyslog.override {
+  withKrb5 = false;
+  withSystemd = false;
+  withJemalloc = false;
+  withMysql = false;
+  withPostgres = false;
+  withDbi = false;
+  withNetSnmp = false;
+  withUuid = false;
+  withCurl = false;
+  withGnutls = false;
+  withGcrypt = false;
+  withLognorm = false;
+  withMaxminddb = false;
+  withOpenssl = false;
+  withRelp = false;
+  withKsi = false;
+  withLogging = false;
+  withNet = false;
+  withHadoop = false;
+  withRdkafka = false;
+  withMongo = false;
+  withCzmq = false;
+  withRabbitmq = false;
+  withHiredis = false;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b21df77052b..1852fa1b5337 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1935,33 +1935,6 @@ with pkgs;
 
   roundcubePlugins = recurseIntoAttrs (callPackage ../servers/roundcube/plugins { });
 
-  rsyslog-light = rsyslog.override {
-    withKrb5 = false;
-    withSystemd = false;
-    withJemalloc = false;
-    withMysql = false;
-    withPostgres = false;
-    withDbi = false;
-    withNetSnmp = false;
-    withUuid = false;
-    withCurl = false;
-    withGnutls = false;
-    withGcrypt = false;
-    withLognorm = false;
-    withMaxminddb = false;
-    withOpenssl = false;
-    withRelp = false;
-    withKsi = false;
-    withLogging = false;
-    withNet = false;
-    withHadoop = false;
-    withRdkafka = false;
-    withMongo = false;
-    withCzmq = false;
-    withRabbitmq = false;
-    withHiredis = false;
-  };
-
   xmlsort = perlPackages.XMLFilterSort;
 
   mcelog = callPackage ../os-specific/linux/mcelog {
