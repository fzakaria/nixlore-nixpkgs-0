From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/scion: use new json schema and update CLI flags
Date: Fri, 21 Aug 2026 14:20:30 +0000
Message-ID: <555078.patch.a63d445212c6@nixpkgs.nixlore.dev>
In-Reply-To: <555078@nixpkgs.nixlore.dev>
References: <555078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555078/commits/a63d445212c64c86e189aec622a8a3b85e4c8adf
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/scion/freestanding-deployment/default.nix    | 2 +-
 nixos/tests/scion/freestanding-deployment/topology1.json | 6 +++---
 nixos/tests/scion/freestanding-deployment/topology2.json | 6 +++---
 nixos/tests/scion/freestanding-deployment/topology3.json | 8 ++++----
 nixos/tests/scion/freestanding-deployment/topology4.json | 4 ++--
 nixos/tests/scion/freestanding-deployment/topology5.json | 4 ++--
 6 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/nixos/tests/scion/freestanding-deployment/default.nix b/nixos/tests/scion/freestanding-deployment/default.nix
index f90ec65cc9cd..e49887ddcb47 100644
--- a/nixos/tests/scion/freestanding-deployment/default.nix
+++ b/nixos/tests/scion/freestanding-deployment/default.nix
@@ -122,7 +122,7 @@ in
           ret=0
           for as in "$@"
           do
-            scion ping "$as,127.0.0.1" -c 3
+            scion ping --sciond default "$as,127.0.0.1" -c 3
             ret=$?
             if [ "$ret" -ne "0" ]; then
               break
diff --git a/nixos/tests/scion/freestanding-deployment/topology1.json b/nixos/tests/scion/freestanding-deployment/topology1.json
index 9494121421a0..3f16eef3ac44 100644
--- a/nixos/tests/scion/freestanding-deployment/topology1.json
+++ b/nixos/tests/scion/freestanding-deployment/topology1.json
@@ -21,7 +21,7 @@
       "interfaces": {
         "1": {
           "underlay": {
-            "public": "192.168.1.1:50014",
+            "local": "192.168.1.1:50014",
             "remote": "192.168.1.4:50014"
           },
           "isd_as": "42-ffaa:1:4",
@@ -30,7 +30,7 @@
         },
         "2": {
           "underlay": {
-            "public": "192.168.1.1:50012",
+            "local": "192.168.1.1:50012",
             "remote": "192.168.1.2:50012"
           },
           "isd_as": "42-ffaa:1:2",
@@ -39,7 +39,7 @@
         },
         "3": {
           "underlay": {
-            "public": "192.168.1.1:50013",
+            "local": "192.168.1.1:50013",
             "remote": "192.168.1.3:50013"
           },
           "isd_as": "42-ffaa:1:3",
diff --git a/nixos/tests/scion/freestanding-deployment/topology2.json b/nixos/tests/scion/freestanding-deployment/topology2.json
index d576ea6ed307..666b18ce7275 100644
--- a/nixos/tests/scion/freestanding-deployment/topology2.json
+++ b/nixos/tests/scion/freestanding-deployment/topology2.json
@@ -21,7 +21,7 @@
       "interfaces": {
         "1": {
           "underlay": {
-            "public": "192.168.1.2:50012",
+            "local": "192.168.1.2:50012",
             "remote": "192.168.1.1:50012"
           },
           "isd_as": "42-ffaa:1:1",
@@ -30,7 +30,7 @@
         },
         "2": {
           "underlay": {
-            "public": "192.168.1.2:50023",
+            "local": "192.168.1.2:50023",
             "remote": "192.168.1.3:50023"
           },
           "isd_as": "42-ffaa:1:3",
@@ -39,7 +39,7 @@
         },
         "3": {
           "underlay": {
-            "public": "192.168.1.2:50025",
+            "local": "192.168.1.2:50025",
             "remote": "192.168.1.5:50025"
           },
           "isd_as": "42-ffaa:1:5",
diff --git a/nixos/tests/scion/freestanding-deployment/topology3.json b/nixos/tests/scion/freestanding-deployment/topology3.json
index 8f9a8bd260a9..762be95bb8bf 100644
--- a/nixos/tests/scion/freestanding-deployment/topology3.json
+++ b/nixos/tests/scion/freestanding-deployment/topology3.json
@@ -21,7 +21,7 @@
       "interfaces": {
         "1": {
           "underlay": {
-            "public": "192.168.1.3:50013",
+            "local": "192.168.1.3:50013",
             "remote": "192.168.1.1:50013"
           },
           "isd_as": "42-ffaa:1:1",
@@ -30,7 +30,7 @@
         },
         "2": {
           "underlay": {
-            "public": "192.168.1.3:50023",
+            "local": "192.168.1.3:50023",
             "remote": "192.168.1.2:50023"
           },
           "isd_as": "42-ffaa:1:2",
@@ -39,7 +39,7 @@
         },
         "3": {
           "underlay": {
-            "public": "192.168.1.3:50034",
+            "local": "192.168.1.3:50034",
             "remote": "192.168.1.4:50034"
           },
           "isd_as": "42-ffaa:1:4",
@@ -48,7 +48,7 @@
         },
         "4": {
           "underlay": {
-            "public": "192.168.1.3:50035",
+            "local": "192.168.1.3:50035",
             "remote": "192.168.1.5:50035"
           },
           "isd_as": "42-ffaa:1:5",
diff --git a/nixos/tests/scion/freestanding-deployment/topology4.json b/nixos/tests/scion/freestanding-deployment/topology4.json
index 6dc847b1711d..7a66f0ba5786 100644
--- a/nixos/tests/scion/freestanding-deployment/topology4.json
+++ b/nixos/tests/scion/freestanding-deployment/topology4.json
@@ -19,7 +19,7 @@
       "interfaces": {
         "1": {
           "underlay": {
-            "public": "192.168.1.4:50014",
+            "local": "192.168.1.4:50014",
             "remote": "192.168.1.1:50014"
           },
           "isd_as": "42-ffaa:1:1",
@@ -28,7 +28,7 @@
         },
         "2": {
           "underlay": {
-            "public": "192.168.1.4:50034",
+            "local": "192.168.1.4:50034",
             "remote": "192.168.1.3:50034"
           },
           "isd_as": "42-ffaa:1:3",
diff --git a/nixos/tests/scion/freestanding-deployment/topology5.json b/nixos/tests/scion/freestanding-deployment/topology5.json
index 8bbb2eac72fc..cdddf50fbf52 100644
--- a/nixos/tests/scion/freestanding-deployment/topology5.json
+++ b/nixos/tests/scion/freestanding-deployment/topology5.json
@@ -19,7 +19,7 @@
       "interfaces": {
         "1": {
           "underlay": {
-            "public": "192.168.1.5:50025",
+            "local": "192.168.1.5:50025",
             "remote": "192.168.1.2:50025"
           },
           "isd_as": "42-ffaa:1:2",
@@ -28,7 +28,7 @@
         },
         "2": {
           "underlay": {
-            "public": "192.168.1.5:50035",
+            "local": "192.168.1.5:50035",
             "remote": "192.168.1.3:50035"
           },
           "isd_as": "42-ffaa:1:3",
