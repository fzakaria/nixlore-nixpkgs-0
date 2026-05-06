From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/38] nixos/nghttpx: user,group,{frontend,backend}-{read,write}-timeout
Date: Wed, 06 May 2026 22:22:28 +0000
Message-ID: <517462.patch.3e20b8367423@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/3e20b8367423d2c0763be5558b9d7ccd284a338f
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To configure necessary timeouts and parameterize user/group.
---
 .../services/networking/nghttpx/default.nix   | 22 +++++---
 .../networking/nghttpx/nghttpx-options.nix    | 50 +++++++++++++++++++
 2 files changed, 65 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/nghttpx/default.nix b/nixos/modules/services/networking/nghttpx/default.nix
index e7fd446e6b0f..05d528c18da1 100644
--- a/nixos/modules/services/networking/nghttpx/default.nix
+++ b/nixos/modules/services/networking/nghttpx/default.nix
@@ -78,7 +78,7 @@ let
     ${lib.optionalString (null != cfg.tls) ("private-key-file=" + cfg.tls.key)}
     ${lib.optionalString (null != cfg.tls) ("certificate-file=" + cfg.tls.crt)}
 
-    user=nghttpx
+    user=${cfg.user}
 
     ${lib.concatMapStringsSep "\n" renderFrontend cfg.frontends}
     ${lib.concatMapStringsSep "\n" renderBackend cfg.backends}
@@ -89,6 +89,11 @@ let
     workers=${toString cfg.workers}
     rlimit-nofile=${toString cfg.rlimit-nofile}
 
+    frontend-read-timeout=${cfg.frontend-read-timeout}
+    frontend-write-timeout=${cfg.frontend-write-timeout}
+    backend-read-timeout=${cfg.backend-read-timeout}
+    backend-write-timeout=${cfg.backend-write-timeout}
+
     ${lib.optionalString cfg.single-thread "single-thread=yes"}
     ${lib.optionalString cfg.single-process "single-process=yes"}
 
@@ -101,12 +106,15 @@ in
   ];
 
   config = lib.mkIf cfg.enable {
-
-    users.groups.nghttpx = { };
-    users.users.nghttpx = {
-      group = config.users.groups.nghttpx.name;
-      isSystemUser = true;
-    };
+    users.users =
+      lib.mkIf
+        (cfg.user == "nghttpx")
+        { nghttpx.group = cfg.group; nghttpx.isSystemUser = true; };
+
+    users.groups =
+      lib.mkIf
+        (cfg.group == "nghttpx")
+        { nghttpx = { }; };
 
     systemd.services = {
       nghttpx = {
diff --git a/nixos/modules/services/networking/nghttpx/nghttpx-options.nix b/nixos/modules/services/networking/nghttpx/nghttpx-options.nix
index f59f02a7d1d0..66cfdaf66338 100644
--- a/nixos/modules/services/networking/nghttpx/nghttpx-options.nix
+++ b/nixos/modules/services/networking/nghttpx/nghttpx-options.nix
@@ -65,6 +65,24 @@
       '';
     };
 
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "nghttpx";
+      description = ''
+        User to drop privileges to.
+
+        Please see https://nghttp2.org/documentation/nghttpx.1.html#cmdoption-nghttpx--user
+      '';
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "nghttpx";
+      description = ''
+        Group to drop privileges to.
+      '';
+    };
+
     single-process = lib.mkOption {
       type = lib.types.bool;
       default = false;
@@ -141,5 +159,37 @@
         Please see <https://nghttp2.org/documentation/nghttpx.1.html#cmdoption-nghttpx--rlimit-nofile>
       '';
     };
+
+    backend-read-timeout = lib.mkOption {
+      type = lib.types.str;
+      default = "1m";
+      description = ''
+        Specify read timeout for backend connection.
+      '';
+    };
+
+    backend-write-timeout = lib.mkOption {
+      type = lib.types.str;
+      default = "30s";
+      description = ''
+        Specify write timeout for backend connection.
+      '';
+    };
+
+    frontend-read-timeout = lib.mkOption {
+      type = lib.types.str;
+      default = "1m";
+      description = ''
+        Specify read timeout for HTTP/1.1 frontend connection
+      '';
+    };
+
+    frontend-write-timeout = lib.mkOption {
+      type = lib.types.str;
+      default = "30s";
+      description = ''
+        Specify write timeout for all frontend connections
+      '';
+    };
   };
 }
