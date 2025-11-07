From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib: init package types
Date: Fri, 07 Nov 2025 19:17:15 +0000
Message-ID: <459543.patch.e0d3dd020b50@nixpkgs.nixlore.dev>
In-Reply-To: <459543@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543/commits/e0d3dd020b502a611c851e6e02178a87c9d85259
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix       |  1 +
 lib/package-types.nix | 52 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 lib/package-types.nix

diff --git a/lib/default.nix b/lib/default.nix
index 661f76bed0ef..33bd55611635 100644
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
index 000000000000..eb41ff7fdba6
--- /dev/null
+++ b/lib/package-types.nix
@@ -0,0 +1,52 @@
+{ lib }:
+# Types of packages
+# A series of attribute sets which map different package types between various SBOM formats.
+# Supporting:
+# - CycloneDX Component Type: https://cyclonedx.org/docs/1.7/json/#components_items_type
+# - SPDX Software Purpose vocab: https://spdx.github.io/spdx-spec/v3.0.1/model/Software/Vocabularies/SoftwarePurpose/
+lib.genAttrs
+  [
+    "application"
+    "framework"
+    "library"
+    "container"
+    "platform"
+    "device"
+    "firmware"
+    "file"
+    "data"
+  ]
+  (name: {
+    cyclonedx = name;
+    spdx = name;
+  })
+// {
+  operating-system = {
+    cyclonedx = "operating-system";
+    spdx = "operatingSystem";
+  };
+  device-driver = {
+    cyclonedx = "device-driver";
+    spdx = "deviceDriver";
+  };
+  disk-image = {
+    cyclonedx = "file";
+    spdx = "diskImage";
+  };
+  documentation = {
+    cyclonedx = "file";
+    spdx = "documentation";
+  };
+  executable = {
+    cyclonedx = "application";
+    spdx = "executable";
+  };
+  filesystem-image = {
+    cyclonedx = "file";
+    spdx = "filesystemImage";
+  };
+  patch = {
+    cyclonedx = "file";
+    spdx = "patch";
+  };
+}
