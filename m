From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter338: 3.38.0-0.2.pre -> 3.38.0
Date: Wed, 12 Nov 2025 21:06:24 +0000
Message-ID: <461043.patch.4f5e6edadf9c@nixpkgs.nixlore.dev>
In-Reply-To: <461043@nixpkgs.nixlore.dev>
References: <461043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461043/commits/4f5e6edadf9c159b0a2434734877d81255455bcb
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/flutter/default.nix | 42 +++++----
 .../flutter/update/get-dart-hashes.nix.in     | 47 +++++-----
 .../compilers/flutter/update/update.py        |  1 -
 .../compilers/flutter/versions/3_38/data.json | 86 +++++++++----------
 4 files changed, 88 insertions(+), 88 deletions(-)

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index 1b3cd7eecfce..846173c1fe2a 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -49,27 +49,31 @@ let
           channel
           ;
 
-        dart = dart.override {
-          version = dartVersion;
-          sources = {
-            "${dartVersion}-x86_64-linux" = fetchzip {
-              url = "https://storage.googleapis.com/dart-archive/channels/${channel}/release/${dartVersion}/sdk/dartsdk-linux-x64-release.zip";
-              hash = dartHash.x86_64-linux;
-            };
-            "${dartVersion}-aarch64-linux" = fetchzip {
-              url = "https://storage.googleapis.com/dart-archive/channels/${channel}/release/${dartVersion}/sdk/dartsdk-linux-arm64-release.zip";
-              hash = dartHash.aarch64-linux;
-            };
-            "${dartVersion}-x86_64-darwin" = fetchzip {
-              url = "https://storage.googleapis.com/dart-archive/channels/${channel}/release/${dartVersion}/sdk/dartsdk-macos-x64-release.zip";
-              hash = dartHash.x86_64-darwin;
-            };
-            "${dartVersion}-aarch64-darwin" = fetchzip {
-              url = "https://storage.googleapis.com/dart-archive/channels/${channel}/release/${dartVersion}/sdk/dartsdk-macos-arm64-release.zip";
-              hash = dartHash.aarch64-darwin;
+        dart =
+          let
+            dartChannel = if lib.strings.hasSuffix ".beta" dartVersion then "beta" else "stable";
+          in
+          dart.override {
+            version = dartVersion;
+            sources = {
+              "${dartVersion}-x86_64-linux" = fetchzip {
+                url = "https://storage.googleapis.com/dart-archive/channels/${dartChannel}/release/${dartVersion}/sdk/dartsdk-linux-x64-release.zip";
+                hash = dartHash.x86_64-linux;
+              };
+              "${dartVersion}-aarch64-linux" = fetchzip {
+                url = "https://storage.googleapis.com/dart-archive/channels/${dartChannel}/release/${dartVersion}/sdk/dartsdk-linux-arm64-release.zip";
+                hash = dartHash.aarch64-linux;
+              };
+              "${dartVersion}-x86_64-darwin" = fetchzip {
+                url = "https://storage.googleapis.com/dart-archive/channels/${dartChannel}/release/${dartVersion}/sdk/dartsdk-macos-x64-release.zip";
+                hash = dartHash.x86_64-darwin;
+              };
+              "${dartVersion}-aarch64-darwin" = fetchzip {
+                url = "https://storage.googleapis.com/dart-archive/channels/${dartChannel}/release/${dartVersion}/sdk/dartsdk-macos-arm64-release.zip";
+                hash = dartHash.aarch64-darwin;
+              };
             };
           };
-        };
         src =
           let
             source = fetchFromGitHub {
diff --git a/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in b/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in
index 44291afd59bc..326b2f672d62 100644
--- a/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in
+++ b/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in
@@ -1,32 +1,29 @@
+{
+  lib,
+  fetchzip,
+}:
+
 let
   dartVersion = "@dart_version@";
   platform = "@platform@";
-  channel = "@channel@";
+  channel = if lib.strings.hasSuffix ".beta" dartVersion then "beta" else "stable";
 in
 {
-  x86_64-linux =
-    { fetchzip }:
-    fetchzip {
-      url = "https://storage.googleapis.com/dart-archive/channels/${channel}/release/${dartVersion}/sdk/dartsdk-linux-x64-release.zip";
-      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
-    };
-  aarch64-linux =
-    { fetchzip }:
-    fetchzip {
-      url = "https://storage.googleapis.com/dart-archive/channels/${channel}/release/${dartVersion}/sdk/dartsdk-linux-arm64-release.zip";
-      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
-    };
-  x86_64-darwin =
-    { fetchzip }:
-    fetchzip {
-      url = "https://storage.googleapis.com/dart-archive/channels/${channel}/release/${dartVersion}/sdk/dartsdk-macos-x64-release.zip";
-      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
-    };
-  aarch64-darwin =
-    { fetchzip }:
-    fetchzip {
-      url = "https://storage.googleapis.com/dart-archive/channels/${channel}/release/${dartVersion}/sdk/dartsdk-macos-arm64-release.zip";
-      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
-    };
+  x86_64-linux = fetchzip {
+    url = "https://storage.googleapis.com/dart-archive/channels/${channel}/release/${dartVersion}/sdk/dartsdk-linux-x64-release.zip";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  };
+  aarch64-linux = fetchzip {
+    url = "https://storage.googleapis.com/dart-archive/channels/${channel}/release/${dartVersion}/sdk/dartsdk-linux-arm64-release.zip";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  };
+  x86_64-darwin = fetchzip {
+    url = "https://storage.googleapis.com/dart-archive/channels/${channel}/release/${dartVersion}/sdk/dartsdk-macos-x64-release.zip";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  };
+  aarch64-darwin = fetchzip {
+    url = "https://storage.googleapis.com/dart-archive/channels/${channel}/release/${dartVersion}/sdk/dartsdk-macos-arm64-release.zip";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  };
 }
 .${platform}
diff --git a/pkgs/development/compilers/flutter/update/update.py b/pkgs/development/compilers/flutter/update/update.py
index d38a7a12ec78..7a28cc46d949 100755
--- a/pkgs/development/compilers/flutter/update/update.py
+++ b/pkgs/development/compilers/flutter/update/update.py
@@ -159,7 +159,6 @@ def get_dart_hashes(dart_version, channel):
         code = load_code(
             "get-dart-hashes.nix",
             dart_version=dart_version,
-            channel=channel,
             platform=platform,
         )
         stderr = nix_build_to_fail(code)
diff --git a/pkgs/development/compilers/flutter/versions/3_38/data.json b/pkgs/development/compilers/flutter/versions/3_38/data.json
index 15778c9d4f05..19ff77abb0b5 100644
--- a/pkgs/development/compilers/flutter/versions/3_38/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_38/data.json
@@ -1,73 +1,73 @@
 {
-  "version": "3.38.0-0.2.pre",
-  "engineVersion": "d7ec7e8064d93a8d8bdd418103ec48cfafbc4841",
+  "version": "3.38.0",
+  "engineVersion": "cb467e31a54207dc987aca5bb0941c4d2e3fd9ed",
   "engineSwiftShaderHash": "sha256-ATVcuxqPHqHOWYyO7DoX9LdgUiO3INUi7m9Mc6ccc1M=",
   "engineSwiftShaderRev": "d040a5bab638bf7c226235c95787ba6288bb6416",
-  "channel": "beta",
+  "channel": "stable",
   "engineHashes": {
     "aarch64-linux": {
-      "aarch64-linux": "sha256-73qdqK1oa+pB8/ruG3DbZ+KHXlGx7oXwiklSXoJFtBU=",
-      "x86_64-linux": "sha256-73qdqK1oa+pB8/ruG3DbZ+KHXlGx7oXwiklSXoJFtBU="
+      "aarch64-linux": "sha256-R/xDU2bj7XvySvusVxAuufDGir1a0gnCsD53Nbu2+8I=",
+      "x86_64-linux": "sha256-R/xDU2bj7XvySvusVxAuufDGir1a0gnCsD53Nbu2+8I="
     },
     "x86_64-linux": {
-      "aarch64-linux": "sha256-WVJB2cjvV1h5GSJ3Y+uFpdZPjFca/XS1am/ctQrZi+g=",
-      "x86_64-linux": "sha256-WVJB2cjvV1h5GSJ3Y+uFpdZPjFca/XS1am/ctQrZi+g="
+      "aarch64-linux": "sha256-XsaWA5RLpdEetSko834cnlqrN81JHnZSUcstmrQf+s0=",
+      "x86_64-linux": "sha256-XsaWA5RLpdEetSko834cnlqrN81JHnZSUcstmrQf+s0="
     }
   },
-  "dartVersion": "3.10.0-290.1.beta",
+  "dartVersion": "3.10.0-290.4.beta",
   "dartHash": {
-    "x86_64-linux": "sha256-ygZTZBUC/ynV8jCIUTYpXU5GoSdo+o+FcNt4RkAvD3I=",
-    "aarch64-linux": "sha256-l3f1mo2zeB9C9fwAoTrRQEXhe8PCEhbmwT4w14H/ZJ4=",
-    "x86_64-darwin": "sha256-cLwwRwNvXGkJh0T5rr5jgzbRJXPed2uQzKPhiU0/kXs=",
-    "aarch64-darwin": "sha256-Iy+cmlBSCTQAMdT3e7Zt1f5p4CGtq/xewMl+gxzcjtM="
+    "x86_64-linux": "sha256-BCJCTY+GW/bAOKm7VwJDbBQWTyK6UM4B0EfJYadthbQ=",
+    "aarch64-linux": "sha256-8XMLSwMZptD68Cy/CBdqhghg+G8oEyB4gfmynVlBm6A=",
+    "x86_64-darwin": "sha256-kqABjGtoIM61fBkyA8p772lw9Eom/qEFJblN6q9fuzU=",
+    "aarch64-darwin": "sha256-m71JDsQlStgbQoOxq2Nk9bu+5QCpaatAjfY3VlGYWZE="
   },
-  "flutterHash": "sha256-axcR0M1jQjll+D0fQobgHcX98ysGzYN+s3OgdUddmLc=",
+  "flutterHash": "sha256-1vfWfkKYWuPo3Quy6Whx3C5N9ib1sQBsJBaxCGPxt6I=",
   "artifactHashes": {
     "android": {
-      "aarch64-darwin": "sha256-IvM7Yxq0bJpkRZTfVvkYltn4kgltNE/7sP7no8Qwv7M=",
-      "aarch64-linux": "sha256-oTn2X/8UysTArqFc6i5kzdV3s3noJXcd5kigMued34Q=",
-      "x86_64-darwin": "sha256-IvM7Yxq0bJpkRZTfVvkYltn4kgltNE/7sP7no8Qwv7M=",
-      "x86_64-linux": "sha256-oTn2X/8UysTArqFc6i5kzdV3s3noJXcd5kigMued34Q="
+      "aarch64-darwin": "sha256-gt3qj5v0T+J+xs0saDtZIgxTZkgEx0qyggkLdtkkOl8=",
+      "aarch64-linux": "sha256-sy5QY9i7Mt11ELq793LaTkhgyZuI66ayzt3mG4+liAk=",
+      "x86_64-darwin": "sha256-gt3qj5v0T+J+xs0saDtZIgxTZkgEx0qyggkLdtkkOl8=",
+      "x86_64-linux": "sha256-sy5QY9i7Mt11ELq793LaTkhgyZuI66ayzt3mG4+liAk="
     },
     "fuchsia": {
-      "aarch64-darwin": "sha256-C+45buxCUl5kRfl9nFDwDj65HkM4r/Z8tz9F1aqlsHY=",
-      "aarch64-linux": "sha256-C+45buxCUl5kRfl9nFDwDj65HkM4r/Z8tz9F1aqlsHY=",
-      "x86_64-darwin": "sha256-C+45buxCUl5kRfl9nFDwDj65HkM4r/Z8tz9F1aqlsHY=",
-      "x86_64-linux": "sha256-C+45buxCUl5kRfl9nFDwDj65HkM4r/Z8tz9F1aqlsHY="
+      "aarch64-darwin": "sha256-y7nH2IHaY174h8Q5h7+IS7XFBf6HLtp4zDeSIhPIYd8=",
+      "aarch64-linux": "sha256-y7nH2IHaY174h8Q5h7+IS7XFBf6HLtp4zDeSIhPIYd8=",
+      "x86_64-darwin": "sha256-y7nH2IHaY174h8Q5h7+IS7XFBf6HLtp4zDeSIhPIYd8=",
+      "x86_64-linux": "sha256-y7nH2IHaY174h8Q5h7+IS7XFBf6HLtp4zDeSIhPIYd8="
     },
     "ios": {
-      "aarch64-darwin": "sha256-fwQ3PSD5fNqqCEMSZ+e9DuGuZ/vZ82Tc+vjBX20aqaQ=",
-      "aarch64-linux": "sha256-fwQ3PSD5fNqqCEMSZ+e9DuGuZ/vZ82Tc+vjBX20aqaQ=",
-      "x86_64-darwin": "sha256-fwQ3PSD5fNqqCEMSZ+e9DuGuZ/vZ82Tc+vjBX20aqaQ=",
-      "x86_64-linux": "sha256-fwQ3PSD5fNqqCEMSZ+e9DuGuZ/vZ82Tc+vjBX20aqaQ="
+      "aarch64-darwin": "sha256-NGIXOFMvBaNUS3tbIyeummn2fvo7j3sRYlbNGjyRx1M=",
+      "aarch64-linux": "sha256-NGIXOFMvBaNUS3tbIyeummn2fvo7j3sRYlbNGjyRx1M=",
+      "x86_64-darwin": "sha256-NGIXOFMvBaNUS3tbIyeummn2fvo7j3sRYlbNGjyRx1M=",
+      "x86_64-linux": "sha256-NGIXOFMvBaNUS3tbIyeummn2fvo7j3sRYlbNGjyRx1M="
     },
     "linux": {
-      "aarch64-darwin": "sha256-9SNHFyTBUicTibXWN7kvFNsI1bZspz7BznwaNd8irwU=",
-      "aarch64-linux": "sha256-9SNHFyTBUicTibXWN7kvFNsI1bZspz7BznwaNd8irwU=",
-      "x86_64-darwin": "sha256-cU0tc23FCjz0TsfalcFLFSS3MqeBtIN/H8EMIxcaLos=",
-      "x86_64-linux": "sha256-cU0tc23FCjz0TsfalcFLFSS3MqeBtIN/H8EMIxcaLos="
+      "aarch64-darwin": "sha256-nxUx89QYIq7LnTYKyNKhV1awsTtxWrl3SyYmE+9ndNA=",
+      "aarch64-linux": "sha256-nxUx89QYIq7LnTYKyNKhV1awsTtxWrl3SyYmE+9ndNA=",
+      "x86_64-darwin": "sha256-RfKUykeZNoL1o3nwEq5i+7Zih/ZzOFMJZLULGqcKZV8=",
+      "x86_64-linux": "sha256-RfKUykeZNoL1o3nwEq5i+7Zih/ZzOFMJZLULGqcKZV8="
     },
     "macos": {
-      "aarch64-darwin": "sha256-g1ETjdKMk8kR8mM45dkt2sV9tjq+jLZ18tHk1PbCJLA=",
-      "aarch64-linux": "sha256-g1ETjdKMk8kR8mM45dkt2sV9tjq+jLZ18tHk1PbCJLA=",
-      "x86_64-darwin": "sha256-g1ETjdKMk8kR8mM45dkt2sV9tjq+jLZ18tHk1PbCJLA=",
-      "x86_64-linux": "sha256-g1ETjdKMk8kR8mM45dkt2sV9tjq+jLZ18tHk1PbCJLA="
+      "aarch64-darwin": "sha256-abKCt+CSr4Rp6WU8k9ZW7PFi77JxvvQjHLpxU3LpYOA=",
+      "aarch64-linux": "sha256-abKCt+CSr4Rp6WU8k9ZW7PFi77JxvvQjHLpxU3LpYOA=",
+      "x86_64-darwin": "sha256-abKCt+CSr4Rp6WU8k9ZW7PFi77JxvvQjHLpxU3LpYOA=",
+      "x86_64-linux": "sha256-abKCt+CSr4Rp6WU8k9ZW7PFi77JxvvQjHLpxU3LpYOA="
     },
     "universal": {
-      "aarch64-darwin": "sha256-V3ImxYK12PYaB7zX5FnvCJoiIG6DhzQkflJT/hYi4iw=",
-      "aarch64-linux": "sha256-iNHp9UGYI6Q8kWbfw6UhgEu80nBBYLboJMou1uzUPtI=",
-      "x86_64-darwin": "sha256-YMeoAm3HmYnrAcSaAtjoJHRSUDHhMtxdDS5iiGw5YaU=",
-      "x86_64-linux": "sha256-4otDADLa0HoFsyasQSaoNu018mwSjXDQOiUQUEgxE1g="
+      "aarch64-darwin": "sha256-F6FV3Abx9LoTdUL89wFtiULGNY0UeWJCidQVz+Ilm7E=",
+      "aarch64-linux": "sha256-byJU21sgdJQMr82jNQAaztmwXPYixUXJQqMnavralvw=",
+      "x86_64-darwin": "sha256-NCtsRLArB0Y8AJ/ES7qEnsHnyC2snuQ2Wd7JrsBuqsY=",
+      "x86_64-linux": "sha256-x3Qz0n95KHs3week3HahnUrwqiOxy3eoohectLhezgA="
     },
     "web": {
-      "aarch64-darwin": "sha256-jcJNYQGyvYd7fITCUk4PNvuFJsfEbKzkFqcubifILA4=",
-      "aarch64-linux": "sha256-jcJNYQGyvYd7fITCUk4PNvuFJsfEbKzkFqcubifILA4=",
-      "x86_64-darwin": "sha256-jcJNYQGyvYd7fITCUk4PNvuFJsfEbKzkFqcubifILA4=",
-      "x86_64-linux": "sha256-jcJNYQGyvYd7fITCUk4PNvuFJsfEbKzkFqcubifILA4="
+      "aarch64-darwin": "sha256-QjeD8GqiWDT3YNks1BZ8FQ7fOqbWcQG3vqQ7jgyccZE=",
+      "aarch64-linux": "sha256-QjeD8GqiWDT3YNks1BZ8FQ7fOqbWcQG3vqQ7jgyccZE=",
+      "x86_64-darwin": "sha256-QjeD8GqiWDT3YNks1BZ8FQ7fOqbWcQG3vqQ7jgyccZE=",
+      "x86_64-linux": "sha256-QjeD8GqiWDT3YNks1BZ8FQ7fOqbWcQG3vqQ7jgyccZE="
     },
     "windows": {
-      "x86_64-darwin": "sha256-tetSC5y9Zb5tNPR2mm9ukP0cZRmYVdAzVipF7mMAn1U=",
-      "x86_64-linux": "sha256-tetSC5y9Zb5tNPR2mm9ukP0cZRmYVdAzVipF7mMAn1U="
+      "x86_64-darwin": "sha256-Vg7hhLhnq9k52Pov5BwCoSoKYD3EQSNZZtExgL9n/5U=",
+      "x86_64-linux": "sha256-Vg7hhLhnq9k52Pov5BwCoSoKYD3EQSNZZtExgL9n/5U="
     }
   },
   "pubspecLock": {
