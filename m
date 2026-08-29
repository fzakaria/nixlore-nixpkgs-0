From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] temurin-bin-{25,26}: fix `jlink`
Date: Sat, 29 Aug 2026 10:02:33 +0000
Message-ID: <557654.patch.d5b36a819101@nixpkgs.nixlore.dev>
In-Reply-To: <557654@nixpkgs.nixlore.dev>
References: <557654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557654/commits/d5b36a819101d1d814257ad3890efbbd3d864899
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/temurin-bin/generate-sources.py |   2 +-
 .../compilers/temurin-bin/jdk-linux-base.nix  |  21 ++-
 .../compilers/temurin-bin/jdk-linux.nix       |   6 +-
 .../compilers/temurin-bin/sources.json        | 126 ++++++++++++++++++
 4 files changed, 148 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/temurin-bin/generate-sources.py b/pkgs/development/compilers/temurin-bin/generate-sources.py
index dd8257efb435..5f2c5eb738c8 100755
--- a/pkgs/development/compilers/temurin-bin/generate-sources.py
+++ b/pkgs/development/compilers/temurin-bin/generate-sources.py
@@ -8,7 +8,7 @@ import sys
 
 all_feature_versions = (8, 11, 17, 21, 25, 26)
 oses = ("mac", "linux", "alpine-linux")
-types = ("jre", "jdk")
+types = ("jre", "jdk", "jmods")
 impls = ("hotspot",)
 
 arch_to_nixos = {
diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
index 42cc9add8331..8c2c1a728e67 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
@@ -2,6 +2,7 @@
   name-prefix ? "temurin",
   brand-name ? "Eclipse Temurin",
   sourcePerArch,
+  jmodsSourcePreArch ? null,
   knownVulnerabilities ? [ ],
 }:
 
@@ -58,9 +59,16 @@ let
 
     version = sourcePerArch.${cpuName}.version or "unsupported";
 
-    src = fetchurl {
-      inherit (sourcePerArch.${cpuName}) url sha256;
-    };
+    srcs = [
+      (fetchurl {
+        inherit (sourcePerArch.${cpuName}) url sha256;
+      })
+    ]
+    ++ lib.optional (jmodsSourcePreArch != null) (fetchurl {
+      inherit (jmodsSourcePreArch.${cpuName}) url sha256;
+    });
+
+    sourceRoot = ".";
 
     buildInputs = [
       alsa-lib # libasound.so wanted by lib/libjsound.so
@@ -85,9 +93,12 @@ let
     dontStrip = 1;
 
     installPhase = ''
-      cd ..
+      # compatible semeru jdk
+      TARGET_SOURCE=$(find . -maxdepth 1 -type d ! -name "." ! -name "*jmods" -print -quit)
+
+      mv "$TARGET_SOURCE" $out
 
-      mv $sourceRoot $out
+      ${lib.optionalString (jmodsSourcePreArch != null) "mv */ $out/jmods"}
 
       # jni.h expects jni_md.h to be in the header search path.
       ln -s $out/include/linux/*_md.h $out/include/
diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux.nix b/pkgs/development/compilers/temurin-bin/jdk-linux.nix
index 8e8af9fb4bce..cf66907d2283 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux.nix
@@ -30,11 +30,15 @@ in
   jdk-21 = common { sourcePerArch = sources.jdk.openjdk21; };
   jre-21 = common { sourcePerArch = sources.jre.openjdk21; };
 
-  jdk-25 = common { sourcePerArch = sources.jdk.openjdk25; };
+  jdk-25 = common {
+    sourcePerArch = sources.jdk.openjdk25;
+    jmodsSourcePreArch = sources.jmods.openjdk25;
+  };
   jre-25 = common { sourcePerArch = sources.jre.openjdk25; };
 
   jdk-26 = withModernDrvAttrs (common {
     sourcePerArch = sources.jdk.openjdk26;
+    jmodsSourcePreArch = sources.jmods.openjdk26;
   });
   jre-26 = withModernDrvAttrs (common {
     sourcePerArch = sources.jre.openjdk26;
diff --git a/pkgs/development/compilers/temurin-bin/sources.json b/pkgs/development/compilers/temurin-bin/sources.json
index 1f02476d332f..72ad5a235dd6 100644
--- a/pkgs/development/compilers/temurin-bin/sources.json
+++ b/pkgs/development/compilers/temurin-bin/sources.json
@@ -81,6 +81,40 @@
           }
         }
       },
+      "jmods": {
+        "openjdk25": {
+          "aarch64": {
+            "build": "1",
+            "sha256": "b3c364e085bcbd0511aa09998adeeb13ad15b6ae7fd67bd537e8835490846f45",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_aarch64_alpine-linux_hotspot_25.0.4.1_1.tar.gz",
+            "version": "25.0.4"
+          },
+          "packageType": "jmods",
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "1",
+            "sha256": "a1f6aedda39de5f55a4a600dfb1af1456e780d2a3fb672a51f5d9d57fa227257",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_x64_alpine-linux_hotspot_25.0.4.1_1.tar.gz",
+            "version": "25.0.4"
+          }
+        },
+        "openjdk26": {
+          "aarch64": {
+            "build": "10",
+            "sha256": "365d9b76959a386dbec68a1518b7b55b32ebd2885a8326dfced4f8ead543860a",
+            "url": "https://github.com/adoptium/temurin26-binaries/releases/download/jdk-26.0.2%2B10/OpenJDK26U-jmods_aarch64_alpine-linux_hotspot_26.0.2_10.tar.gz",
+            "version": "26.0.2"
+          },
+          "packageType": "jmods",
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "10",
+            "sha256": "0b275f0d5dbc4f0e5f5d65be8bfe73fc9c97d5e1f3391831a929ec9a1bba5cd9",
+            "url": "https://github.com/adoptium/temurin26-binaries/releases/download/jdk-26.0.2%2B10/OpenJDK26U-jmods_x64_alpine-linux_hotspot_26.0.2_10.tar.gz",
+            "version": "26.0.2"
+          }
+        }
+      },
       "jre": {
         "openjdk11": {
           "packageType": "jre",
@@ -357,6 +391,64 @@
           }
         }
       },
+      "jmods": {
+        "openjdk25": {
+          "aarch64": {
+            "build": "1",
+            "sha256": "ffd6173fa4cb625b1649f68d9ca260ca5319c312a45d1cd5781664253d249b81",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_aarch64_linux_hotspot_25.0.4.1_1.tar.gz",
+            "version": "25.0.4"
+          },
+          "packageType": "jmods",
+          "powerpc64le": {
+            "build": "1",
+            "sha256": "741195678997234c711a43f55c10f9e316099ec199637333d58be960e5e63f30",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_ppc64le_linux_hotspot_25.0.4.1_1.tar.gz",
+            "version": "25.0.4"
+          },
+          "riscv64": {
+            "build": "1",
+            "sha256": "38831323d381ff969b19f38a32a35c0a1a151ee247a88705b2c9967765a08abc",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_riscv64_linux_hotspot_25.0.4.1_1.tar.gz",
+            "version": "25.0.4"
+          },
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "1",
+            "sha256": "c51cb1900283b00e7f9b1db1c6e430cc168d43ed240f496eb34b4d5796fdb81d",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_x64_linux_hotspot_25.0.4.1_1.tar.gz",
+            "version": "25.0.4"
+          }
+        },
+        "openjdk26": {
+          "aarch64": {
+            "build": "1",
+            "sha256": "9848917dea420da0224d622a4129a9d5b5ce3e4dc9c48da1fb0ebf75e74a4e3f",
+            "url": "https://github.com/adoptium/temurin26-binaries/releases/download/jdk-26.0.2.1%2B1/OpenJDK26U-jmods_aarch64_linux_hotspot_26.0.2.1_1.tar.gz",
+            "version": "26.0.2"
+          },
+          "packageType": "jmods",
+          "powerpc64le": {
+            "build": "10",
+            "sha256": "b769da9c6d8cb9a8e8c26a914f0a1cc42cd4882bc0c1274f267fcdf361d82056",
+            "url": "https://github.com/adoptium/temurin26-binaries/releases/download/jdk-26.0.2%2B10/OpenJDK26U-jmods_ppc64le_linux_hotspot_26.0.2_10.tar.gz",
+            "version": "26.0.2"
+          },
+          "riscv64": {
+            "build": "10",
+            "sha256": "a78a64e904807bb9088e9609b4bd8044f48f007329ad0a1d53d99d9d7f4bfae7",
+            "url": "https://github.com/adoptium/temurin26-binaries/releases/download/jdk-26.0.2%2B10/OpenJDK26U-jmods_riscv64_linux_hotspot_26.0.2_10.tar.gz",
+            "version": "26.0.2"
+          },
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "1",
+            "sha256": "b228deac666f049ce67e905bb6831e1762fb7124e40b08d27d0b4673e2b74938",
+            "url": "https://github.com/adoptium/temurin26-binaries/releases/download/jdk-26.0.2.1%2B1/OpenJDK26U-jmods_x64_linux_hotspot_26.0.2.1_1.tar.gz",
+            "version": "26.0.2"
+          }
+        }
+      },
       "jre": {
         "openjdk11": {
           "aarch64": {
@@ -645,6 +737,40 @@
           }
         }
       },
+      "jmods": {
+        "openjdk25": {
+          "aarch64": {
+            "build": "1",
+            "sha256": "182f3c09df135883f3800bfd5e1e5b65a2cd44172863be8e7db48bb3d8233bd9",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_aarch64_mac_hotspot_25.0.4.1_1.tar.gz",
+            "version": "25.0.4"
+          },
+          "packageType": "jmods",
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "1",
+            "sha256": "340589fb77ddd796a042fc6542e4c5964ba0e83f8f9f0de6cb0498a61284f185",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_x64_mac_hotspot_25.0.4.1_1.tar.gz",
+            "version": "25.0.4"
+          }
+        },
+        "openjdk26": {
+          "aarch64": {
+            "build": "1",
+            "sha256": "77d7ee337d469fb0dce813b33ed78748cba127e31276648e252d3b1a15b5d03c",
+            "url": "https://github.com/adoptium/temurin26-binaries/releases/download/jdk-26.0.2.1%2B1/OpenJDK26U-jmods_aarch64_mac_hotspot_26.0.2.1_1.tar.gz",
+            "version": "26.0.2"
+          },
+          "packageType": "jmods",
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "1",
+            "sha256": "dbb7a950336b610fd9d823d7ab6169d43e1d1236057815e39b5f9d31058e381f",
+            "url": "https://github.com/adoptium/temurin26-binaries/releases/download/jdk-26.0.2.1%2B1/OpenJDK26U-jmods_x64_mac_hotspot_26.0.2.1_1.tar.gz",
+            "version": "26.0.2"
+          }
+        }
+      },
       "jre": {
         "openjdk11": {
           "aarch64": {
