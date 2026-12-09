From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf_37: init at 37.0
Date: Wed, 09 Dec 2026 15:56:51 +0000
Message-ID: <599894.patch.f13cceed08b8@nixpkgs.nixlore.dev>
In-Reply-To: <599894@nixpkgs.nixlore.dev>
References: <599894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599894/commits/f13cceed08b834512bc984191ae722e1dd738383
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v36.2...v37.0

Changelog: https://github.com/protocolbuffers/protobuf/releases/tag/v37.0
---
 pkgs/development/libraries/protobuf/37.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix            | 2 ++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/development/libraries/protobuf/37.nix

diff --git a/pkgs/development/libraries/protobuf/37.nix b/pkgs/development/libraries/protobuf/37.nix
new file mode 100644
index 000000000000..50ccb5cf2cbf
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/37.nix
@@ -0,0 +1,9 @@
+{ callPackage, ... }@args:
+
+callPackage ./generic.nix (
+  {
+    version = "37.0";
+    hash = "sha256-2n1Iz7TkbwMCZZBRxKCIfv5HPEaZffS4KV25E9oS4R8=";
+  }
+  // args
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b81ae5b6b9a9..12ca86f3d728 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5906,6 +5906,7 @@ with pkgs;
 
   inherit
     ({
+      protobuf_37 = callPackage ../development/libraries/protobuf/37.nix { };
       protobuf_36 = callPackage ../development/libraries/protobuf/36.nix { };
       protobuf_35 = callPackage ../development/libraries/protobuf/35.nix { };
       protobuf_34 = callPackage ../development/libraries/protobuf/34.nix { };
@@ -5926,6 +5927,7 @@ with pkgs;
         abseil-cpp = abseil-cpp_202103;
       };
     })
+    protobuf_37
     protobuf_36
     protobuf_35
     protobuf_34
