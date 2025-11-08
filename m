From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] lib: init package types
Date: Sat, 08 Nov 2025 15:15:25 +0000
Message-ID: <459780.patch.c5d31fbf8e64@nixpkgs.nixlore.dev>
In-Reply-To: <459780@nixpkgs.nixlore.dev>
References: <459780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459780/commits/c5d31fbf8e64df315ba4c1d15b7fd277d8942df8
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix       |  1 +
 lib/package-types.nix | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 lib/package-types.nix

diff --git a/lib/default.nix b/lib/default.nix
index e10332ca58dd..73efc9de2648 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -75,6 +75,7 @@ let
       # constants
       licenses = callLibs ./licenses.nix;
       sourceTypes = callLibs ./source-types.nix;
+      packageTypes = callLibs ./package-types.nix;
       systems = callLibs ./systems;
 
       # serialization
diff --git a/lib/package-types.nix b/lib/package-types.nix
new file mode 100644
index 000000000000..d0ce562c629b
--- /dev/null
+++ b/lib/package-types.nix
@@ -0,0 +1,15 @@
+{ lib }:
+# Types of packages
+# Based on the CycloneDX component type - https://cyclonedx.org/docs/1.7/json/#components_items_type
+lib.genAttrs [
+  "application"
+  "framework"
+  "library"
+  "container"
+  "runtime"
+  "operating-system"
+  "device-driver"
+  "firmware"
+  "file"
+  "data"
+] lib.id
