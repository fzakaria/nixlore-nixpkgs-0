From: "Stanislaw Pitucha" <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] swift-build: patch hardcoded paths
Date: Wed, 07 Oct 2026 03:52:25 +0000
Message-ID: <571168.patch.a59f362bdf21@nixpkgs.nixlore.dev>
In-Reply-To: <571168@nixpkgs.nixlore.dev>
References: <571168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571168/commits/a59f362bdf2191bc0e81833473910233a031abd3
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-build/package.nix   | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
index e13b8b65de2f..bcc4cacde24e 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
@@ -25,6 +25,7 @@
   xcbuild,
   swift_release,
   swift_sources,
+  re-derq,
 }:
 
 let
@@ -96,6 +97,14 @@ stdenv.mkDerivation (finalAttrs: {
     # Use the path to `swift` to find the plugin server binary
     substituteInPlace Sources/SWBCore/Settings/Settings.swift \
       --replace-fail '\(toolchain.path.str)/usr/bin/swift-plugin-server' ${lib.getExe' swift.swiftc "swift-plugin-server"}
+    substituteInPlace Sources/SWBTaskConstruction/TaskProducers/OtherTaskProducers/GeneratedFilesTaskProducer.swift \
+      --replace-fail '/usr/bin/derq' ${lib.getExe re-derq}
+    substituteInPlace Sources/SwiftBuildTestSupport/CoreQualificationTester.swift \
+      --replace-fail '/usr/bin/derq' ${lib.getExe re-derq}
+    substituteInPlace Tests/SWBTaskConstructionTests/PlatformTaskConstructionTests.swift \
+      --replace-fail '/usr/bin/derq' ${lib.getExe re-derq}
+    substituteInPlace Sources/SWBCore/SpecImplementations/Tools/MkdirTool.swift \
+      --replace-fail '/bin/mkdir' 'mkdir'
   '';
 
   strictDeps = true;
