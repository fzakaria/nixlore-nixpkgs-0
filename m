From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] swiftPackages_ng.swift-format: init at 6.2.4
Date: Sun, 30 Aug 2026 03:43:14 +0000
Message-ID: <557896.patch.f82fc8a2092b@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/f82fc8a2092b58b0911bec386a6fe17f0563e860
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sw/swift-format/Package.resolved  | 41 +++++++++++++++
 .../by-name/sw/swift-format/package.nix       | 52 +++++++++++++++++++
 .../compilers/swift_ng/sources-6.2.json       |  6 +++
 3 files changed, 99 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-format/Package.resolved
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-format/package.nix

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-format/Package.resolved b/pkgs/development/compilers/swift_ng/by-name/sw/swift-format/Package.resolved
new file mode 100644
index 000000000000..94c7fd80deef
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-format/Package.resolved
@@ -0,0 +1,41 @@
+{
+  "pins" : [
+    {
+      "identity" : "swift-argument-parser",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/apple/swift-argument-parser.git",
+      "state" : {
+        "revision" : "6a52f3251125d74daf04fcbd5e6f08a75d074382",
+        "version" : "1.8.2"
+      }
+    },
+    {
+      "identity" : "swift-cmark",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/swiftlang/swift-cmark.git",
+      "state" : {
+        "revision" : "924936d0427cb25a61169739a7660230bffa6ea6",
+        "version" : "0.8.0"
+      }
+    },
+    {
+      "identity" : "swift-markdown",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/apple/swift-markdown.git",
+      "state" : {
+        "revision" : "3c6f9523da3a1ec2fd829673e472d95b8097a3b8",
+        "version" : "0.8.0"
+      }
+    },
+    {
+      "identity" : "swift-syntax",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/swiftlang/swift-syntax.git",
+      "state" : {
+        "branch" : "release/6.2",
+        "revision" : "5a87516fc3dddbd23cb76358eb489915ee86b444"
+      }
+    }
+  ],
+  "version" : 2
+}
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-format/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-format/package.nix
new file mode 100644
index 000000000000..09d6b8c80e97
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-format/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchSwiftPMDeps,
+  stdenv,
+  swift,
+  swiftpm,
+  swift_release,
+  swift_sources,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swift-format";
+  version = swift_release;
+
+  src = fetchFromGitHub {
+    owner = "swiftlang";
+    repo = "swift-format";
+    tag = "swift-${finalAttrs.version}-RELEASE";
+    inherit (swift_sources.swift-format) hash;
+  };
+
+  strictDeps = true;
+
+  swiftpmDeps = fetchSwiftPMDeps {
+    inherit (finalAttrs) pname version src;
+    inherit (swift_sources.swift-format.swiftpmDeps) hash;
+
+    # Upstream doesn’t provide `Package.resolved`.
+    postPatch = ''
+      ln -s ${./Package.resolved} Package.resolved
+    '';
+  };
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ];
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  __structuredAttrs = true;
+
+  meta = {
+    mainProgram = "swift-format";
+    homepage = "https://github.com/swiftlang/swift-format";
+    description = "Swift code formatter";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
diff --git a/pkgs/development/compilers/swift_ng/sources-6.2.json b/pkgs/development/compilers/swift_ng/sources-6.2.json
index 9d1d2acb6835..6d78b3718f52 100644
--- a/pkgs/development/compilers/swift_ng/sources-6.2.json
+++ b/pkgs/development/compilers/swift_ng/sources-6.2.json
@@ -42,6 +42,12 @@
   "swift-experimental-string-processing": {
     "hash": "sha256-WtLLqdvYTmLWSS5q42b8yXFrJcC+dUy4uTuCeIflRFs="
   },
+  "swift-format": {
+    "hash": "sha256-01lnZFaFAcjWN9Hn0y60gEANz7RbYRvjESysYqB9iSo=",
+    "swiftpmDeps": {
+      "hash": "sha256-UAvKJKEN32FVILwdADqXAZ7opS3Tf3e7Qp+RhD4R4QE="
+    }
+  },
   "swift-foundation": {
     "hash": "sha256-otE5EGG53zadZVZ0P67rr+4h4x/c3rWWEdZyL23Mxio="
   },
