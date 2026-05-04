From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] nixos/tests/containers*: nix.enable = false
Date: Mon, 04 May 2026 21:31:42 +0000
Message-ID: <516645.patch.41efdeb55b5c@nixpkgs.nixlore.dev>
In-Reply-To: <516645@nixpkgs.nixlore.dev>
References: <516645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516645/commits/41efdeb55b5c1413965a8e3dcd1023d47bc1f994
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers-bridge.nix              | 2 ++
 nixos/tests/containers-custom-pkgs.nix         | 2 ++
 nixos/tests/containers-ephemeral.nix           | 1 +
 nixos/tests/containers-extra_veth.nix          | 1 +
 nixos/tests/containers-gateway.nix             | 9 ++++++---
 nixos/tests/containers-hosts.nix               | 8 ++++++--
 nixos/tests/containers-imperative.nix          | 1 +
 nixos/tests/containers-ip.nix                  | 2 ++
 nixos/tests/containers-ipv6-slaac.nix          | 2 ++
 nixos/tests/containers-macvlans.nix            | 2 ++
 nixos/tests/containers-names.nix               | 4 +++-
 nixos/tests/containers-physical_interfaces.nix | 5 +++++
 nixos/tests/containers-portforward.nix         | 1 +
 nixos/tests/containers-reloadable.nix          | 3 +++
 nixos/tests/containers-require-bind-mounts.nix | 4 +++-
 nixos/tests/containers-restart_networking.nix  | 1 +
 nixos/tests/containers-tmpfs.nix               | 4 +++-
 nixos/tests/containers-unified-hierarchy.nix   | 4 +++-
 18 files changed, 47 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/containers-bridge.nix b/nixos/tests/containers-bridge.nix
index cfcabab14b5c..0f2278d1cbad 100644
--- a/nixos/tests/containers-bridge.nix
+++ b/nixos/tests/containers-bridge.nix
@@ -49,6 +49,7 @@ in
         localAddress = containerIp;
         localAddress6 = containerIp6;
         config = {
+          nix.enable = false; # disabled by default on the host. See all-tests.nix / tag(no-nix-by-default)
           services.httpd.enable = true;
           services.httpd.adminAddr = "foo@example.org";
           networking.firewall.allowedTCPPorts = [ 80 ];
@@ -60,6 +61,7 @@ in
         privateNetwork = true;
         hostBridge = "br0";
         config = {
+          nix.enable = false; # disabled by default on the host. See all-tests.nix / tag(no-nix-by-default)
           services.httpd.enable = true;
           services.httpd.adminAddr = "foo@example.org";
           networking.firewall.allowedTCPPorts = [ 80 ];
diff --git a/nixos/tests/containers-custom-pkgs.nix b/nixos/tests/containers-custom-pkgs.nix
index b341232fd8cd..44236f809308 100644
--- a/nixos/tests/containers-custom-pkgs.nix
+++ b/nixos/tests/containers-custom-pkgs.nix
@@ -37,6 +37,8 @@ in
           {
             nixpkgs.pkgs = customPkgs;
             system.extraDependencies = [ pkgs.hello ];
+
+            nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
           };
       };
     };
diff --git a/nixos/tests/containers-ephemeral.nix b/nixos/tests/containers-ephemeral.nix
index 798962967704..ade0cd8b275e 100644
--- a/nixos/tests/containers-ephemeral.nix
+++ b/nixos/tests/containers-ephemeral.nix
@@ -26,6 +26,7 @@
             };
           };
           networking.firewall.allowedTCPPorts = [ 80 ];
+          nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
         };
       };
     };
diff --git a/nixos/tests/containers-extra_veth.nix b/nixos/tests/containers-extra_veth.nix
index fe8b3873afcb..152a6590bbaa 100644
--- a/nixos/tests/containers-extra_veth.nix
+++ b/nixos/tests/containers-extra_veth.nix
@@ -63,6 +63,7 @@
         };
         config = {
           networking.firewall.allowedTCPPorts = [ 80 ];
+          nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
         };
       };
 
diff --git a/nixos/tests/containers-gateway.nix b/nixos/tests/containers-gateway.nix
index 48a29f6c99dc..afef1e1a0a31 100644
--- a/nixos/tests/containers-gateway.nix
+++ b/nixos/tests/containers-gateway.nix
@@ -39,9 +39,12 @@ in
       hostBridge = "br0";
       localAddress = containerIp4;
       localAddress6 = containerIp6;
-      config.networking = {
-        defaultGateway.address = hostIp4;
-        defaultGateway6.address = hostIp6;
+      config = {
+        networking = {
+          defaultGateway.address = hostIp4;
+          defaultGateway6.address = hostIp6;
+        };
+        nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
       };
     };
   };
diff --git a/nixos/tests/containers-hosts.nix b/nixos/tests/containers-hosts.nix
index 4e827e7c3983..7ec1209c2fbf 100644
--- a/nixos/tests/containers-hosts.nix
+++ b/nixos/tests/containers-hosts.nix
@@ -29,7 +29,9 @@
         localAddress = "10.10.0.1";
         hostAddress = "10.10.0.254";
 
-        config = { };
+        config = {
+          nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
+        };
       };
 
       containers.netmask = {
@@ -38,7 +40,9 @@
         hostBridge = "br0";
         localAddress = "10.11.0.1/24";
 
-        config = { };
+        config = {
+          nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
+        };
       };
     };
 
diff --git a/nixos/tests/containers-imperative.nix b/nixos/tests/containers-imperative.nix
index ad029d3aa309..67f6b1f7043b 100644
--- a/nixos/tests/containers-imperative.nix
+++ b/nixos/tests/containers-imperative.nix
@@ -19,6 +19,7 @@
 
       boot.enableContainers = true;
 
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
       # XXX: Sandbox setup fails while trying to hardlink files from the host's
       #      store file system into the prepared chroot directory.
       nix.settings.sandbox = false;
diff --git a/nixos/tests/containers-ip.nix b/nixos/tests/containers-ip.nix
index 7465813775e0..6e876b67fbfb 100644
--- a/nixos/tests/containers-ip.nix
+++ b/nixos/tests/containers-ip.nix
@@ -8,6 +8,8 @@ let
         adminAddr = "foo@example.org";
       };
       networking.firewall.allowedTCPPorts = [ 80 ];
+
+      nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
     };
   };
 
diff --git a/nixos/tests/containers-ipv6-slaac.nix b/nixos/tests/containers-ipv6-slaac.nix
index ee35c45fe9e4..2826be530370 100644
--- a/nixos/tests/containers-ipv6-slaac.nix
+++ b/nixos/tests/containers-ipv6-slaac.nix
@@ -104,6 +104,8 @@ in
 
           services.httpd.enable = true;
           networking.firewall.allowedTCPPorts = [ 80 ];
+
+          nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
         };
       };
     };
diff --git a/nixos/tests/containers-macvlans.nix b/nixos/tests/containers-macvlans.nix
index 7b9644d0542f..9290b1448f17 100644
--- a/nixos/tests/containers-macvlans.nix
+++ b/nixos/tests/containers-macvlans.nix
@@ -47,6 +47,7 @@ in
                 }
               ];
             };
+            nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
           };
         };
 
@@ -63,6 +64,7 @@ in
                 }
               ];
             };
+            nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
           };
         };
       };
diff --git a/nixos/tests/containers-names.nix b/nixos/tests/containers-names.nix
index 65f2763c50b3..bdbadf5252a1 100644
--- a/nixos/tests/containers-names.nix
+++ b/nixos/tests/containers-names.nix
@@ -19,7 +19,9 @@
             privateNetwork = true;
             hostAddress = "192.168.${subnet}.1";
             localAddress = "192.168.${subnet}.2";
-            config = { };
+            config = {
+              nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
+            };
           };
 
         in
diff --git a/nixos/tests/containers-physical_interfaces.nix b/nixos/tests/containers-physical_interfaces.nix
index 0cc36a1673c3..1f91f3abf199 100644
--- a/nixos/tests/containers-physical_interfaces.nix
+++ b/nixos/tests/containers-physical_interfaces.nix
@@ -22,6 +22,7 @@
               }
             ];
             networking.firewall.enable = false;
+            nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
           };
         };
       };
@@ -44,6 +45,7 @@
 
           config = {
             networking.firewall.enable = false;
+            nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
           };
         };
       };
@@ -65,6 +67,7 @@
               }
             ];
             networking.firewall.enable = false;
+            nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
           };
         };
       };
@@ -90,6 +93,7 @@
               }
             ];
             networking.firewall.enable = false;
+            nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
           };
         };
       };
@@ -116,6 +120,7 @@
               }
             ];
             networking.firewall.enable = false;
+            nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
           };
         };
       };
diff --git a/nixos/tests/containers-portforward.nix b/nixos/tests/containers-portforward.nix
index 90b0620d757a..499f3e439021 100644
--- a/nixos/tests/containers-portforward.nix
+++ b/nixos/tests/containers-portforward.nix
@@ -36,6 +36,7 @@ in
           services.httpd.enable = true;
           services.httpd.adminAddr = "foo@example.org";
           networking.firewall.allowedTCPPorts = [ 80 ];
+          nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
         };
       };
 
diff --git a/nixos/tests/containers-reloadable.nix b/nixos/tests/containers-reloadable.nix
index 3d6803143a85..4e2115197887 100644
--- a/nixos/tests/containers-reloadable.nix
+++ b/nixos/tests/containers-reloadable.nix
@@ -12,6 +12,7 @@
         containers.test1 = {
           autoStart = true;
           config.environment.etc.check.text = "client_base";
+          config.nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
         };
 
         # prevent make-test-python.nix to change IP
@@ -22,6 +23,7 @@
             environment.etc.check.text = lib.mkForce "client_c1";
             services.httpd.enable = true;
             services.httpd.adminAddr = "nixos@example.com";
+            nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
           };
         };
 
@@ -29,6 +31,7 @@
           containers.test1.config = {
             environment.etc.check.text = lib.mkForce "client_c2";
             services.nginx.enable = true;
+            nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
           };
         };
       };
diff --git a/nixos/tests/containers-require-bind-mounts.nix b/nixos/tests/containers-require-bind-mounts.nix
index eb65a619c7e9..5bd1faa03908 100644
--- a/nixos/tests/containers-require-bind-mounts.nix
+++ b/nixos/tests/containers-require-bind-mounts.nix
@@ -8,7 +8,9 @@
       bindMounts = {
         "/srv/data" = { };
       };
-      config = { };
+      config = {
+        nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
+      };
     };
 
     virtualisation.fileSystems = {
diff --git a/nixos/tests/containers-restart_networking.nix b/nixos/tests/containers-restart_networking.nix
index 42b8351afdf7..12a47e2d319a 100644
--- a/nixos/tests/containers-restart_networking.nix
+++ b/nixos/tests/containers-restart_networking.nix
@@ -22,6 +22,7 @@
               prefixLength = 24;
             }
           ];
+          nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
         };
       };
 
diff --git a/nixos/tests/containers-tmpfs.nix b/nixos/tests/containers-tmpfs.nix
index d83a2b69326a..1cdcfa9f0274 100644
--- a/nixos/tests/containers-tmpfs.nix
+++ b/nixos/tests/containers-tmpfs.nix
@@ -23,7 +23,9 @@
           # Add a tmpfs on a path that does not exist
           "/some/random/path"
         ];
-        config = { };
+        config = {
+          nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
+        };
       };
 
       virtualisation.additionalPaths = [ pkgs.stdenv ];
diff --git a/nixos/tests/containers-unified-hierarchy.nix b/nixos/tests/containers-unified-hierarchy.nix
index 417f68d0d31d..ecd1ee54cd4a 100644
--- a/nixos/tests/containers-unified-hierarchy.nix
+++ b/nixos/tests/containers-unified-hierarchy.nix
@@ -11,7 +11,9 @@
       containers = {
         test-container = {
           autoStart = true;
-          config = { };
+          config = {
+            nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
+          };
         };
       };
     };
