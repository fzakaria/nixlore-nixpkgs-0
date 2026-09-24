From: "Casey Link" <14830+Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temurin-bin-27: init at 27.0.0
Date: Thu, 24 Sep 2026 10:42:19 +0000
Message-ID: <566472.patch.33257ecf11a4@nixpkgs.nixlore.dev>
In-Reply-To: <566472@nixpkgs.nixlore.dev>
References: <566472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566472/commits/33257ecf11a4b97dfb24a4e8f2e7bb6dc8c13e12
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/adoptium/temurin27-binaries/releases/tag/jdk-27%2B35

Assisted-by: pi (OpenAI gpt-6-astra)
---
 .../compilers/temurin-bin/generate-sources.py |   2 +-
 .../compilers/temurin-bin/jdk-darwin.nix      |   7 +
 .../compilers/temurin-bin/jdk-linux.nix       |   8 +
 .../compilers/temurin-bin/sources.json        | 144 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   3 +
 5 files changed, 163 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/temurin-bin/generate-sources.py b/pkgs/development/compilers/temurin-bin/generate-sources.py
index 5f2c5eb738c8..7a8799dacca6 100755
--- a/pkgs/development/compilers/temurin-bin/generate-sources.py
+++ b/pkgs/development/compilers/temurin-bin/generate-sources.py
@@ -6,7 +6,7 @@ import os
 import requests
 import sys
 
-all_feature_versions = (8, 11, 17, 21, 25, 26)
+all_feature_versions = (8, 11, 17, 21, 25, 26, 27)
 oses = ("mac", "linux", "alpine-linux")
 types = ("jre", "jdk", "jmods")
 impls = ("hotspot",)
diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin.nix
index d39c747f29d0..907cd7418bde 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-darwin.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-darwin.nix
@@ -34,4 +34,11 @@ in
   jre-26 = withModernDrvAttrs (common {
     sourcePerArch = sources.jre.openjdk26;
   });
+
+  jdk-27 = withModernDrvAttrs (common {
+    sourcePerArch = sources.jdk.openjdk27;
+  });
+  jre-27 = withModernDrvAttrs (common {
+    sourcePerArch = sources.jre.openjdk27;
+  });
 }
diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux.nix b/pkgs/development/compilers/temurin-bin/jdk-linux.nix
index cf66907d2283..ba98f2ffb51c 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux.nix
@@ -43,4 +43,12 @@ in
   jre-26 = withModernDrvAttrs (common {
     sourcePerArch = sources.jre.openjdk26;
   });
+
+  jdk-27 = withModernDrvAttrs (common {
+    sourcePerArch = sources.jdk.openjdk27;
+    jmodsSourcePreArch = sources.jmods.openjdk27;
+  });
+  jre-27 = withModernDrvAttrs (common {
+    sourcePerArch = sources.jre.openjdk27;
+  });
 }
diff --git a/pkgs/development/compilers/temurin-bin/sources.json b/pkgs/development/compilers/temurin-bin/sources.json
index 72ad5a235dd6..bddf25f639a1 100644
--- a/pkgs/development/compilers/temurin-bin/sources.json
+++ b/pkgs/development/compilers/temurin-bin/sources.json
@@ -70,6 +70,22 @@
             "version": "26.0.2"
           }
         },
+        "openjdk27": {
+          "aarch64": {
+            "build": "35",
+            "sha256": "440353d641e7726396dff5d9a9d0d17c05a070dc25664c20f9d7efafc2f16cf7",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jdk_aarch64_alpine-linux_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          },
+          "packageType": "jdk",
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "35",
+            "sha256": "45aef7cd5ae667c6f5dd100c96a99e5a00e61c512664bb13326cf149b7d37e0f",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jdk_x64_alpine-linux_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          }
+        },
         "openjdk8": {
           "packageType": "jdk",
           "vmType": "hotspot",
@@ -113,6 +129,22 @@
             "url": "https://github.com/adoptium/temurin26-binaries/releases/download/jdk-26.0.2%2B10/OpenJDK26U-jmods_x64_alpine-linux_hotspot_26.0.2_10.tar.gz",
             "version": "26.0.2"
           }
+        },
+        "openjdk27": {
+          "aarch64": {
+            "build": "35",
+            "sha256": "0c51ba206711e45902d3109b130631e6bdf96a7f39a401114bf165159ad22dcc",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jmods_aarch64_alpine-linux_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          },
+          "packageType": "jmods",
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "35",
+            "sha256": "b72df3249081b1ada8ef31f22d8fc8fd78f79083c1a79495b32e0c00bcea8031",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jmods_x64_alpine-linux_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          }
         }
       },
       "jre": {
@@ -184,6 +216,22 @@
             "version": "26.0.2"
           }
         },
+        "openjdk27": {
+          "aarch64": {
+            "build": "35",
+            "sha256": "65177a444f1a8201ef6e557c6f24c1dded80ae2e4dc33987fb31173f6c06cd74",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jre_aarch64_alpine-linux_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          },
+          "packageType": "jre",
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "35",
+            "sha256": "09323dd71131eb7f30a98cd4a6e050fe10135a23ab5e7ad01b0e097e533ce7c3",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jre_x64_alpine-linux_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          }
+        },
         "openjdk8": {
           "packageType": "jre",
           "vmType": "hotspot",
@@ -356,6 +404,28 @@
             "version": "26.0.2"
           }
         },
+        "openjdk27": {
+          "aarch64": {
+            "build": "35",
+            "sha256": "e4ec5c7276290c7bde0baecba9a29be4962f5388684296406a9799d465936087",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jdk_aarch64_linux_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          },
+          "packageType": "jdk",
+          "riscv64": {
+            "build": "35",
+            "sha256": "270d74d7732adbaa7af4e153154126c144e6000bb736fd0985421f75075555aa",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jdk_riscv64_linux_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          },
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "35",
+            "sha256": "1cf69a4848ffb728b3b260dfd45206a51566ab571a02a30092271d4c580bccbc",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jdk_x64_linux_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          }
+        },
         "openjdk8": {
           "aarch64": {
             "build": "1",
@@ -447,6 +517,28 @@
             "url": "https://github.com/adoptium/temurin26-binaries/releases/download/jdk-26.0.2.1%2B1/OpenJDK26U-jmods_x64_linux_hotspot_26.0.2.1_1.tar.gz",
             "version": "26.0.2"
           }
+        },
+        "openjdk27": {
+          "aarch64": {
+            "build": "35",
+            "sha256": "e543d187c501ecb755ebb5359790c0135a22a947cb278d85e0e38d5a3658a8f3",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jmods_aarch64_linux_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          },
+          "packageType": "jmods",
+          "riscv64": {
+            "build": "35",
+            "sha256": "ca0a577dc9efcaa7c43a83162dcebf56ba089ff9fe5fae68eade9fdfbbef7361",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jmods_riscv64_linux_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          },
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "35",
+            "sha256": "b9188bac7c0e4836f5b69b2401812d8add4a98eb0cfc2590c29d66dfd965ae5b",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jmods_x64_linux_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          }
         }
       },
       "jre": {
@@ -608,6 +700,28 @@
             "version": "26.0.2"
           }
         },
+        "openjdk27": {
+          "aarch64": {
+            "build": "35",
+            "sha256": "a41b54098373f1ca8f75ee344db19b93ac39eca6c529c3ee9dc50f4b3e7857de",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jre_aarch64_linux_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          },
+          "packageType": "jre",
+          "riscv64": {
+            "build": "35",
+            "sha256": "e3fda3a63acd66f70995b09016734f5f9b61d140f1c08207d2bd4195ef9b7267",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jre_riscv64_linux_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          },
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "35",
+            "sha256": "2cb1b81ab49f516e5aeb28ee8acf3c73d64c77ca432ac959c6511a335342d8e9",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jre_x64_linux_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          }
+        },
         "openjdk8": {
           "aarch64": {
             "build": "1",
@@ -726,6 +840,16 @@
             "version": "26.0.2"
           }
         },
+        "openjdk27": {
+          "aarch64": {
+            "build": "35",
+            "sha256": "a59626c926f0146a286cb535fc9a46499d6c46b3d79ae72168bbf18438fe49dd",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jdk_aarch64_mac_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          },
+          "packageType": "jdk",
+          "vmType": "hotspot"
+        },
         "openjdk8": {
           "packageType": "jdk",
           "vmType": "hotspot",
@@ -769,6 +893,16 @@
             "url": "https://github.com/adoptium/temurin26-binaries/releases/download/jdk-26.0.2.1%2B1/OpenJDK26U-jmods_x64_mac_hotspot_26.0.2.1_1.tar.gz",
             "version": "26.0.2"
           }
+        },
+        "openjdk27": {
+          "aarch64": {
+            "build": "35",
+            "sha256": "f332a0f7093f8e3d9fdda4de5e737d063610bdf7f074f4e7fb7dcc7709923df4",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jmods_aarch64_mac_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          },
+          "packageType": "jmods",
+          "vmType": "hotspot"
         }
       },
       "jre": {
@@ -852,6 +986,16 @@
             "version": "26.0.2"
           }
         },
+        "openjdk27": {
+          "aarch64": {
+            "build": "35",
+            "sha256": "b7a665a922c072986177a141d313c0dc634609024c523711924c28c0a96fd3e8",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jre_aarch64_mac_hotspot_27_35.tar.gz",
+            "version": "27.0.0"
+          },
+          "packageType": "jre",
+          "vmType": "hotspot"
+        },
         "openjdk8": {
           "packageType": "jre",
           "vmType": "hotspot",
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16da8d14a411..9a20e7ecd0e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3046,6 +3046,9 @@ with pkgs;
   powerline = with python3Packages; toPythonApplication powerline;
 
   ### DEVELOPMENT / COMPILERS
+  temurin-bin-27 = javaPackages.compiler.temurin-bin.jdk-27;
+  temurin-jre-bin-27 = javaPackages.compiler.temurin-bin.jre-27;
+
   temurin-bin-26 = javaPackages.compiler.temurin-bin.jdk-26;
   temurin-jre-bin-26 = javaPackages.compiler.temurin-bin.jre-26;
 
