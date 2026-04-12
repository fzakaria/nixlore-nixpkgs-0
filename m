From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] treewide: remove nobody/nogroup from examples
Date: Sun, 12 Apr 2026 21:48:46 +0000
Message-ID: <509391.patch.577b32b084a3@nixpkgs.nixlore.dev>
In-Reply-To: <509391@nixpkgs.nixlore.dev>
References: <509391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509391/commits/577b32b084a372c19629804835076e8446781593
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nobody/nogroup pair of should only ever be used by NFS to map remote
uid/guids that are missing locally. Every other use is an abuse and
generally a security concern.

Specifically, they're NOT some special user/group that can be used to
run programs without giving them any privileges. In fact, the opposite
is true: the more programs you run as nobody/nogroup the more valuable
files and resources become accessible to "nobody" and consequently
exposed to a potentially compromised program.

This removes mentions of nobody/nogroup from documentation and examples.
---
 nixos/modules/hardware/cpu/x86-msr.nix        |  4 +-
 .../modules/services/networking/nftables.nix  |  3 +-
 nixos/modules/services/networking/ocserv.nix  |  4 +-
 .../services/web-servers/mighttpd2.nix        |  6 +-
 .../modules/virtualisation/oci-containers.nix |  2 +-
 pkgs/build-support/docker/default.nix         |  1 -
 pkgs/build-support/docker/examples.nix        | 86 +++++++++----------
 7 files changed, 52 insertions(+), 54 deletions(-)

diff --git a/nixos/modules/hardware/cpu/x86-msr.nix b/nixos/modules/hardware/cpu/x86-msr.nix
index 9d8216f16d9d..60c5f5fe8ca9 100644
--- a/nixos/modules/hardware/cpu/x86-msr.nix
+++ b/nixos/modules/hardware/cpu/x86-msr.nix
@@ -45,13 +45,13 @@ in
       owner = mkOption {
         type = str;
         default = "root";
-        example = "nobody";
+        example = "alice";
         description = "Owner ${set}";
       };
       group = mkOption {
         type = str;
         default = defaultGroup;
-        example = "nobody";
+        example = "users";
         description = "Group ${set}";
       };
       mode = mkOption {
diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index 40718c879ccf..5a6671d1ccf3 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -111,7 +111,8 @@ in
       type = lib.types.lines;
       default = "";
       example = lib.literalExpression ''
-        sed 's/skgid meadow/skgid nogroup/g' -i ruleset.conf
+        # replace users/groups that don't exist in the test
+        sed 's/skgid meadow/skgid root/g' -i ruleset.conf
       '';
       description = ''
         This script gets run before the ruleset is checked. It can be used to
diff --git a/nixos/modules/services/networking/ocserv.nix b/nixos/modules/services/networking/ocserv.nix
index 6c403a9b3427..8433faef86a7 100644
--- a/nixos/modules/services/networking/ocserv.nix
+++ b/nixos/modules/services/networking/ocserv.nix
@@ -34,8 +34,8 @@ in
         auth = "plain[passwd=./sample.passwd]"
         tcp-port = 443
         udp-port = 443
-        run-as-user = nobody
-        run-as-group = nogroup
+        run-as-user = ocserv
+        run-as-group = ocserv
         socket-file = /run/ocserv-socket
         server-cert = certs/server-cert.pem
         server-key = certs/server-key.pem
diff --git a/nixos/modules/services/web-servers/mighttpd2.nix b/nixos/modules/services/web-servers/mighttpd2.nix
index 09f5f847f74a..7211016f2e85 100644
--- a/nixos/modules/services/web-servers/mighttpd2.nix
+++ b/nixos/modules/services/web-servers/mighttpd2.nix
@@ -24,10 +24,8 @@ in
         # IP address or "*"
         Host: *
         Debug_Mode: Yes # Yes or No
-        # If available, "nobody" is much more secure for User:.
-        User: root
-        # If available, "nobody" is much more secure for Group:.
-        Group: root
+        User: mighttpd2
+        Group: mighttpd2
         Pid_File: /run/mighty.pid
         Logging: Yes # Yes or No
         Log_File: /var/log/mighty # The directory must be writable by User:
diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index cf1076b4d99a..b7dde1126933 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -197,7 +197,7 @@ let
             Override the username or UID (and optionally groupname or GID) used
             in the container.
           '';
-          example = "nobody:nogroup";
+          example = "alice:users";
         };
 
         volumes = mkOption {
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index ccc6709160ba..92e003c64afb 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -121,7 +121,6 @@ rec {
     inherit
       buildImage
       buildLayeredImage
-      fakeNss
       pullImage
       shadowSetup
       buildImageWithNixDb
diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index d2ff74ded00b..6f7568f492c2 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -11,7 +11,6 @@
   pkgs,
   buildImage,
   buildLayeredImage,
-  fakeNss,
   pullImage,
   shadowSetup,
   buildImageWithNixDb,
@@ -27,11 +26,37 @@ let
   };
   evalMinimalConfig = module: nixosLib.evalModules { modules = [ module ]; };
 
+  nonRootShadowSetup =
+    {
+      user,
+      uid,
+      gid ? uid,
+    }:
+    with pkgs;
+    [
+      (writeTextDir "etc/shadow" ''
+        root:!x:::::::
+        ${user}:!:::::::
+      '')
+      (writeTextDir "etc/passwd" ''
+        root:x:0:0::/root:${runtimeShell}
+        ${user}:x:${toString uid}:${toString gid}::/home/${user}:
+      '')
+      (writeTextDir "etc/group" ''
+        root:x:0:
+        ${user}:x:${toString gid}:
+      '')
+      (writeTextDir "etc/gshadow" ''
+        root:x::
+        ${user}:x::
+      '')
+    ];
+
   nginxArguments =
     let
       nginxPort = "80";
       nginxConf = pkgs.writeText "nginx.conf" ''
-        user nobody nobody;
+        user nginx nginx;
         daemon off;
         error_log /dev/stdout info;
         pid /dev/null;
@@ -55,9 +80,12 @@ let
       name = "nginx-container";
       tag = "latest";
       contents = [
-        fakeNss
         pkgs.nginx
-      ];
+      ]
+      ++ nonRootShadowSetup {
+        uid = 999;
+        user = "nginx";
+      };
 
       extraCommands = ''
         mkdir -p tmp/nginx_client_body
@@ -596,46 +624,18 @@ rec {
   };
 
   # buildLayeredImage with non-root user
-  bashLayeredWithUser =
-    let
-      nonRootShadowSetup =
-        {
-          user,
-          uid,
-          gid ? uid,
-        }:
-        with pkgs;
-        [
-          (writeTextDir "etc/shadow" ''
-            root:!x:::::::
-            ${user}:!:::::::
-          '')
-          (writeTextDir "etc/passwd" ''
-            root:x:0:0::/root:${runtimeShell}
-            ${user}:x:${toString uid}:${toString gid}::/home/${user}:
-          '')
-          (writeTextDir "etc/group" ''
-            root:x:0:
-            ${user}:x:${toString gid}:
-          '')
-          (writeTextDir "etc/gshadow" ''
-            root:x::
-            ${user}:x::
-          '')
-        ];
-    in
-    pkgs.dockerTools.buildLayeredImage {
-      name = "bash-layered-with-user";
-      tag = "latest";
-      contents = [
-        pkgs.bash
-        pkgs.coreutils
-      ]
-      ++ nonRootShadowSetup {
-        uid = 999;
-        user = "somebody";
-      };
+  bashLayeredWithUser = pkgs.dockerTools.buildLayeredImage {
+    name = "bash-layered-with-user";
+    tag = "latest";
+    contents = [
+      pkgs.bash
+      pkgs.coreutils
+    ]
+    ++ nonRootShadowSetup {
+      uid = 999;
+      user = "somebody";
     };
+  };
 
   # basic example, with cross compilation
   cross =
