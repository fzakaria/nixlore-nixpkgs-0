From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf_34: init at 34.0
Date: Wed, 25 Feb 2026 23:48:04 +0000
Message-ID: <494192.patch.61a03c5aca92@nixpkgs.nixlore.dev>
In-Reply-To: <494192@nixpkgs.nixlore.dev>
References: <494192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494192/commits/61a03c5aca928d9d0157471c2b5a1c6cad398fa8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/protocolbuffers/protobuf/releases/tag/v34.0
---
 pkgs/development/libraries/protobuf/34.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix            | 2 ++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/development/libraries/protobuf/34.nix

diff --git a/pkgs/development/libraries/protobuf/34.nix b/pkgs/development/libraries/protobuf/34.nix
new file mode 100644
index 000000000000..eec03e75e67f
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/34.nix
@@ -0,0 +1,9 @@
+{ callPackage, ... }@args:
+
+callPackage ./generic.nix (
+  {
+    version = "34.0";
+    hash = "sha256-qtSP3I7RA7F6tKe+VfGd+oNXMT5HZ/Xl7u4vkefNxX4=";
+  }
+  // args
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1dc3538601b8..938b8474a024 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7319,6 +7319,7 @@ with pkgs;
 
   inherit
     ({
+      protobuf_34 = callPackage ../development/libraries/protobuf/34.nix { };
       protobuf_33 = callPackage ../development/libraries/protobuf/33.nix { };
       protobuf_32 = callPackage ../development/libraries/protobuf/32.nix { };
       protobuf_31 = callPackage ../development/libraries/protobuf/31.nix { };
@@ -7336,6 +7337,7 @@ with pkgs;
         abseil-cpp = abseil-cpp_202103;
       };
     })
+    protobuf_34
     protobuf_33
     protobuf_32
     protobuf_31
