From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] doc/stdenv/meta: add package type section
Date: Fri, 07 Nov 2025 19:17:17 +0000
Message-ID: <459543.patch.bb6ef1f994f2@nixpkgs.nixlore.dev>
In-Reply-To: <459543@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543/commits/bb6ef1f994f2df7b96edac7251f931fcad9c9735
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/redirects.json         | 45 +++++++++++++++++++++++++++
 doc/stdenv/meta.chapter.md | 62 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 107 insertions(+)

diff --git a/doc/redirects.json b/doc/redirects.json
index 8e072af31e4e..519aa6c14a94 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -161,6 +161,48 @@
   "julec-hook-variables": [
     "index.html#julec-hook-variables"
   ],
+  "lib.packageTypes.application": [
+    "index.html#lib.packageTypes.application"
+  ],
+  "lib.packageTypes.container": [
+    "index.html#lib.packageTypes.container"
+  ],
+  "lib.packageTypes.data": [
+    "index.html#lib.packageTypes.data"
+  ],
+  "lib.packageTypes.device-driver": [
+    "index.html#lib.packageTypes.device-driver"
+  ],
+  "lib.packageTypes.documentation": [
+    "index.html#lib.packageTypes.documentation"
+  ],
+  "lib.packageTypes.executable": [
+    "index.html#lib.packageTypes.executable"
+  ],
+  "lib.packageTypes.file": [
+    "index.html#lib.packageTypes.file"
+  ],
+  "lib.packageTypes.filesystem-image": [
+    "index.html#lib.packageTypes.filesystem-image"
+  ],
+  "lib.packageTypes.firmware": [
+    "index.html#lib.packageTypes.firmware"
+  ],
+  "lib.packageTypes.framework": [
+    "index.html#lib.packageTypes.framework"
+  ],
+  "lib.packageTypes.library": [
+    "index.html#lib.packageTypes.library"
+  ],
+  "lib.packageTypes.operating-system": [
+    "index.html#lib.packageTypes.operating-system"
+  ],
+  "lib.packageTypes.patch": [
+    "index.html#lib.packageTypes.patch"
+  ],
+  "lib.packageTypes.runtime": [
+    "index.html#lib.packageTypes.runtime"
+  ],
   "major-ghc-deprecation": [
     "index.html#major-ghc-deprecation"
   ],
@@ -277,6 +319,9 @@
   "sec-meta-identifiers-cpe": [
     "index.html#sec-meta-identifiers-cpe"
   ],
+  "sec-meta-package-type": [
+    "index.html#sec-meta-package-type"
+  ],
   "sec-modify-via-packageOverrides": [
     "index.html#sec-modify-via-packageOverrides"
   ],
diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index 947009869ff1..7523dbcaae19 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -249,6 +249,68 @@ Code to be executed on a peripheral device or embedded controller, built by a th
 
 Code to run on a VM interpreter or JIT compiled into bytecode by a third party. This includes packages which download Java `.jar` files from another source.
 
+## Package Types {#sec-meta-package-type}
+
+As derivations can output various kinds of artifacts, it is difficult to determinate what kind of package a derivation is.
+To solve this, the `packageType` attribute in `meta` exists. This takes the form of a list of attributes of strings.
+Various package types are already defined in `lib.packageTypes`. These support [CycloneDX SBOM](https://cyclonedx.org) & [SPDX SBOM](https://spdx.dev/) but may support more formats in the future.
+
+### `lib.packageTypes.application` {#lib.packageTypes.application}
+
+A generic application, commonly a GUI or CLI tool.
+
+### `lib.packageTypes.framework` {#lib.packageTypes.framework}
+
+A framework used for developing or running applications.
+
+### `lib.packageTypes.library` {#lib.packageTypes.library}
+
+A library, applications and frameworks usually depends on these.
+
+### `lib.packageTypes.container` {#lib.packageTypes.container}
+
+A derivation which contains a runtime format. An example would be a Docker or OCI container as a tarball.
+
+### `lib.packageTypes.runtime` {#lib.packageTypes.runtime}
+
+A derivation which contains a runtime environment. A wrapped environment produced by something like `buildEnv` is an example of this.
+
+### `lib.packageTypes.operating-system` {#lib.packageTypes.operating-system}
+
+A software operating system, a NixOS toplevel derivation is an example of an operating-system type.
+
+### `lib.packageTypes.firmware` {#lib.packageTypes.firmware}
+
+Firmware is a special type of software which provides low-level control of hardware.
+
+### `lib.packageTypes.device-driver` {#lib.packageTypes.device-driver}
+
+A device driver is a piece of software which is loaded in to provide software access to various hardware devices.
+
+### `lib.packageTypes.file` {#lib.packageTypes.file}
+
+A derivation which outputs a file.
+
+### `lib.packageTypes.data` {#lib.packageTypes.data}
+
+A derivation containing data.
+
+### `lib.packageTypes.documentation` {#lib.packageTypes.documentation}
+
+A derivation containing documentation. Maps to the `documentation` purpose in SPDX and the `file` type in CycloneDX.
+
+### `lib.packageTypes.executable` {#lib.packageTypes.executable}
+
+A derivation containing documentation. Maps to the `executable` purpose in SPDX and the `application` type in CycloneDX.
+
+### `lib.packageTypes.filesystem-image` {#lib.packageTypes.filesystem-image}
+
+A derivation containing documentation. Maps to the `filesystemImage` purpose in SPDX and the `file` type in CycloneDX.
+
+### `lib.packageTypes.patch` {#lib.packageTypes.patch}
+
+A derivation containing documentation. Maps to the `patch` purpose in SPDX and the `file` type in CycloneDX.
+
 ## Software identifiers {#sec-meta-identifiers}
 
 Package's `meta.identifiers` attribute specifies information about software identifiers associated with this package. Software identifiers are used, for example:
