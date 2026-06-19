From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] wip: fiduswriter: use test config; use psql; now service starts
Date: Fri, 19 Jun 2026 10:45:32 +0000
Message-ID: <533259.patch.d40c0c09a39b@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/d40c0c09a39b83cc4caa9bd4f1f5e5c65cc53066
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/fiduswriter.nix | 24 ++++++++++++++++++-
 nixos/tests/fiduswriter/configuration-test.py |  9 ++++---
 2 files changed, 29 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/fiduswriter.nix b/nixos/modules/services/web-apps/fiduswriter.nix
index a4c853e0adac..9ff49f78ffb3 100644
--- a/nixos/modules/services/web-apps/fiduswriter.nix
+++ b/nixos/modules/services/web-apps/fiduswriter.nix
@@ -15,6 +15,15 @@ let
 
   cfg = config.services.fiduswriter;
   stateDir = "/var/lib/fiduswriter";
+
+  fidusSrc = "${cfg.package}/${pkgs.python3.sitePackages}/fiduswriter";
+  srcWithConfig = pkgs.symlinkJoin {
+    name = "fiduswriter-with-test-config";
+    paths = [ fidusSrc ];
+    postBuild = ''
+      cp ${../../../tests/fiduswriter/configuration-test.py} $out/configuration.py
+    '';
+  };
 in
 
 {
@@ -40,10 +49,15 @@ in
   config = mkIf cfg.enable {
     systemd.services.fiduswriter = {
       description = "Fidus Writer Collaborative Editor";
+
+      path = [
+        cfg.package
+      ];
+
       environment = {
         PROJECT_PATH = stateDir;
         PYTHONPATH = "${cfg.package.env.PYTHONPATH}";
-        SRC_PATH = "${cfg.package}/${pkgs.python3.sitePackages}/fiduswriter";
+        SRC_PATH = "${srcWithConfig}";
 
         GRANIAN_HOST = cfg.address;
         GRANIAN_PORT = toString cfg.port;
@@ -67,6 +81,14 @@ in
         ln -sf "${cfg.package.passthru.frontend}/static-collected" ${stateDir}/static-collected
         ln -sf "${cfg.package.passthru.frontend}/static-transpile" ${stateDir}/static-transpile
         ln -sf "${cfg.package.passthru.frontend}/static-libs" ${stateDir}/static-libs
+
+        # init db
+        fiduswriter migrate
+        fiduswriter createsuperuser \
+          --username=admin \
+          --email=admin@example.com \
+          --password=secret \
+          --noinput
       '';
 
       wantedBy = [
diff --git a/nixos/tests/fiduswriter/configuration-test.py b/nixos/tests/fiduswriter/configuration-test.py
index ef68731e995e..3c43a89a5a7f 100644
--- a/nixos/tests/fiduswriter/configuration-test.py
+++ b/nixos/tests/fiduswriter/configuration-test.py
@@ -23,9 +23,12 @@ SRC_PATH = os.environ.get("SRC_PATH")
 
 DATABASES = {
     "default": {
-        "ENGINE": "django.db.backends.sqlite3",
-        "NAME": os.path.join(PROJECT_PATH, "fiduswriter.sql"),
-        "CONN_MAX_AGE": 15,
+        "ENGINE": "django.db.backends.postgresql",
+        "NAME": "fiduswriter",
+        "USER": "fiduswriter",
+        "PASSWORD": "password",
+        "HOST": "localhost",
+        "PORT": "5432",
     }
 }
 
