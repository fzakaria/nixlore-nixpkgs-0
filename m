From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: fix withExtraComponents build
Date: Wed, 03 Jun 2026 12:17:37 +0000
Message-ID: <527528.patch.585b8976b6a4@nixpkgs.nixlore.dev>
In-Reply-To: <527528@nixpkgs.nixlore.dev>
References: <527528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527528/commits/585b8976b6a436942dbee7d25c90cec728f61961
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

withExtraComponents pulled in bundled-python3-unix through the alpha/beta -> core dependency closure, reintroducing Google's bundled Python after package.nix removed platform/bundledpythonunix.

Strip bundled-python3 components and dependency edges when update.sh generates components.json, remove their .install metadata, and add a gke-gcloud-auth-plugin passthru test.

This also reverts the Tcl/Tk component inputs added by ed4596bd9611 (google-cloud-sdk: fix build, #468388), since the bundled Python component that needed _tkinter support is no longer generated.

Resolves #527193
---
 .../go/google-cloud-sdk/components.json       | 166 ------------------
 .../go/google-cloud-sdk/components.nix        |   4 -
 pkgs/by-name/go/google-cloud-sdk/package.nix  |   4 +
 pkgs/by-name/go/google-cloud-sdk/update.sh    |   8 +-
 4 files changed, 11 insertions(+), 171 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/components.json b/pkgs/by-name/go/google-cloud-sdk/components.json
index acc4d7db6250..3b9e9a7fe1a7 100644
--- a/pkgs/by-name/go/google-cloud-sdk/components.json
+++ b/pkgs/by-name/go/google-cloud-sdk/components.json
@@ -1575,169 +1575,6 @@
         "version_string": "2.1.31"
       }
     },
-    {
-      "dependencies": [
-        "bundled-python3-windows-x86",
-        "bundled-python3-windows-x86_64",
-        "core"
-      ],
-      "details": {
-        "description": "Provides stand-alone Python 3.14 install.",
-        "display_name": "Bundled Python 3.14"
-      },
-      "gdu_only": false,
-      "id": "bundled-python3",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86",
-          "x86_64"
-        ],
-        "operating_systems": [
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 0,
-        "version_string": "3.14.4"
-      }
-    },
-    {
-      "dependencies": [
-        "bundled-python3-unix-linux-x86_64",
-        "core"
-      ],
-      "details": {
-        "description": "Provides stand-alone Python 3.14.5 installation for UNIX.",
-        "display_name": "Bundled Python 3.14"
-      },
-      "gdu_only": false,
-      "id": "bundled-python3-unix",
-      "is_configuration": false,
-      "is_hidden": false,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86_64"
-        ],
-        "operating_systems": [
-          "LINUX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 0,
-        "version_string": "3.14.5"
-      }
-    },
-    {
-      "data": {
-        "checksum": "5c4ce4eb75b99cd5e06fae99f6e45c42b88df3225699629715dba64a85a7fd39",
-        "contents_checksum": "f23b948b0e0ed0d93d7e3e51375347b1f72212ce6b5d70b4e8729e404e415b8f",
-        "size": 27198113,
-        "source": "components/google-cloud-sdk-bundled-python3-unix-linux-x86_64-20260522195849.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "bundled-python3-unix",
-        "core"
-      ],
-      "details": {
-        "description": "Provides stand-alone Python 3.14.5 installation for UNIX.",
-        "display_name": "Bundled Python 3.14 (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "bundled-python3-unix-linux-x86_64",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86_64"
-        ],
-        "operating_systems": [
-          "LINUX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20260522195849,
-        "version_string": "3.14.5"
-      }
-    },
-    {
-      "data": {
-        "checksum": "393967c25a467c4faaadda895810a1f725d1c2416fc29e1a4f3c08c57e0c6949",
-        "contents_checksum": "78156598f73fc69a32f30a5efac14c526cf8f44ccf2a7e0ef2db75b915331772",
-        "size": 21432688,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86-20260522195849.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "bundled-python3",
-        "core"
-      ],
-      "details": {
-        "description": "Provides stand-alone Python 3.14 install.",
-        "display_name": "Bundled Python 3.14 (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "bundled-python3-windows-x86",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86"
-        ],
-        "operating_systems": [
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20260522195849,
-        "version_string": "3.14.4"
-      }
-    },
-    {
-      "data": {
-        "checksum": "dbe1d783730a03c1fe04b47a1e8611754ee021433e2dbbaf8194fc958355f148",
-        "contents_checksum": "0b369522fe69d7c12f178e1ed3b15f6dd15e8fa94d05f1be10c96e75930f81f4",
-        "size": 23967274,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86_64-20260522195849.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "bundled-python3",
-        "core"
-      ],
-      "details": {
-        "description": "Provides stand-alone Python 3.14 install.",
-        "display_name": "Bundled Python 3.14 (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "bundled-python3-windows-x86_64",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86_64"
-        ],
-        "operating_systems": [
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20260522195849,
-        "version_string": "3.14.4"
-      }
-    },
     {
       "dependencies": [
         "cbt-darwin-arm",
@@ -3265,7 +3102,6 @@
         "type": "tar"
       },
       "dependencies": [
-        "bundled-python3-unix",
         "core-nix",
         "core-win",
         "gcloud-deps",
@@ -3296,7 +3132,6 @@
         "type": "tar"
       },
       "dependencies": [
-        "bundled-python3-unix",
         "core",
         "gcloud-deps",
         "ssh-tools"
@@ -3333,7 +3168,6 @@
         "type": "tar"
       },
       "dependencies": [
-        "bundled-python3-unix",
         "core",
         "gcloud-deps",
         "ssh-tools"
diff --git a/pkgs/by-name/go/google-cloud-sdk/components.nix b/pkgs/by-name/go/google-cloud-sdk/components.nix
index 45a2e619cb7f..636f94918a82 100644
--- a/pkgs/by-name/go/google-cloud-sdk/components.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/components.nix
@@ -6,8 +6,6 @@
   autoPatchelfHook,
   python3,
   libxcrypt-legacy,
-  tcl-8_6,
-  tclPackages,
 }:
 
 let
@@ -179,8 +177,6 @@ let
       ];
       buildInputs = [
         libxcrypt-legacy
-        tcl-8_6
-        tclPackages.tk
       ];
       passthru = {
         dependencies = filterForSystem dependencies;
diff --git a/pkgs/by-name/go/google-cloud-sdk/package.nix b/pkgs/by-name/go/google-cloud-sdk/package.nix
index bc652693d570..e63b94324735 100644
--- a/pkgs/by-name/go/google-cloud-sdk/package.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/package.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation rec {
     if [ -d platform/bundledpythonunix ]; then
       rm -r platform/bundledpythonunix
     fi
+    rm -f .install/bundled-python*
     cp -R * .install $out/google-cloud-sdk/
 
     # Resolve readlink noise in shell initialization
@@ -199,6 +200,9 @@ stdenv.mkDerivation rec {
 
   passthru = {
     inherit components withExtraComponents;
+    tests.gke-gcloud-auth-plugin = withExtraComponents [
+      components.gke-gcloud-auth-plugin
+    ];
     updateScript = ./update.sh;
   };
 
diff --git a/pkgs/by-name/go/google-cloud-sdk/update.sh b/pkgs/by-name/go/google-cloud-sdk/update.sh
index 8ad4f2b6202b..e8f3caf832f8 100755
--- a/pkgs/by-name/go/google-cloud-sdk/update.sh
+++ b/pkgs/by-name/go/google-cloud-sdk/update.sh
@@ -47,4 +47,10 @@ EOF
 
 } > "${PACKAGE_DIR}/data.nix"
 
-curl "${CHANNEL_URL}/components-v${VERSION}.json" -w "\n" > "${PACKAGE_DIR}/components.json"
+# nixpkgs uses its own Python wrapper; do not generate bundled Python components.
+curl -s "${CHANNEL_URL}/components-v${VERSION}.json" | jq '
+    .components |= map(
+      select(.id | startswith("bundled-python3") | not)
+      | .dependencies = ((.dependencies // []) | map(select(startswith("bundled-python3") | not)))
+    )
+' > "${PACKAGE_DIR}/components.json"
