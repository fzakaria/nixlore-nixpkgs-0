From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.liberaforms: init
Date: Tue, 16 Jun 2026 18:07:54 +0000
Message-ID: <532395.patch.ec161c0be8a7@nixpkgs.nixlore.dev>
In-Reply-To: <532395@nixpkgs.nixlore.dev>
References: <532395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532395/commits/ec161c0be8a761df46a511af2a5d152857d57cef
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix   |  1 +
 nixos/tests/liberaforms.nix | 36 ++++++++++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 nixos/tests/liberaforms.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c893b7bc7e8f..23bf6a7c13c8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -895,6 +895,7 @@ in
   lemurs-wayland-script = runTest ./lemurs/lemurs-wayland-script.nix;
   lemurs-xorg = runTest ./lemurs/lemurs-xorg.nix;
   lemurs-xorg-script = runTest ./lemurs/lemurs-xorg-script.nix;
+  liberaforms = runTest ./liberaforms.nix;
   libinput = runTest ./libinput.nix;
   librechat = runTest ./librechat.nix;
   librenms = runTest ./librenms.nix;
diff --git a/nixos/tests/liberaforms.nix b/nixos/tests/liberaforms.nix
new file mode 100644
index 000000000000..948245fbfbb2
--- /dev/null
+++ b/nixos/tests/liberaforms.nix
@@ -0,0 +1,36 @@
+{ lib, ... }:
+{
+  name = "liberaforms";
+  meta.maintainers = lib.teams.ngi.members;
+
+  containers.machine = {
+    services.liberaforms = {
+      enable = true;
+      settings = {
+        FLASK_CONFIG = "default";
+        BASE_URL = "http://127.0.0.1:80";
+        ROOT_USER = "ngi@nixos.org";
+        SECRET_KEY = "a_secret_key";
+        SESSION_TYPE = "filesystem";
+        TOKEN_EXPIRATION = "604800";
+        DEFAULT_TIMEZONE = "Asia/Shanghai";
+        TOTAL_UPLOADS_LIMIT = "1 GB";
+        DEFAULT_USER_UPLOADS_LIMIT = "50 MB";
+        ENABLE_REMOTE_STORAGE = "False";
+        MAX_MEDIA_SIZE = "512000";
+        MAX_ATTACHMENT_SIZE = "1572864";
+        ENABLE_PROMETHEUS_METRICS = "False";
+        ENABLE_RSS_FEED = "False";
+        DEFAULT_LANGUAGE = "en";
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+
+    machine.wait_for_unit("liberaforms.service")
+    machine.wait_until_succeeds("curl --fail http://127.0.0.1:8000/")
+  '';
+}
