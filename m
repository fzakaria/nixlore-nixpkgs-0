From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] swiftPackages: read `swift_release` from a file
Date: Tue, 22 Sep 2026 02:26:10 +0000
Message-ID: <565702.patch.41880671f372@nixpkgs.nixlore.dev>
In-Reply-To: <565702@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702/commits/41880671f37271fb619cc1cdae10db73dcb250ef
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it easier to implement an update script by removing the need to
write or manpiulate Nix code from a Bash script.
---
 pkgs/development/compilers/swift/swift-version | 1 +
 pkgs/top-level/swift-packages.nix              | 9 ++++++++-
 2 files changed, 9 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/swift/swift-version

diff --git a/pkgs/development/compilers/swift/swift-version b/pkgs/development/compilers/swift/swift-version
new file mode 100644
index 000000000000..42cc526d6ca7
--- /dev/null
+++ b/pkgs/development/compilers/swift/swift-version
@@ -0,0 +1 @@
+6.2.4
diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index 5f3bab8c48ab..adb2edcf0bd6 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -1,6 +1,13 @@
 let
   autoCalledPackages = import ./by-name-overlay.nix ../development/compilers/swift/by-name;
 
+  swift_release =
+    let
+      raw_release = builtins.readFile ../development/compilers/swift/swift-version;
+      len = builtins.stringLength raw_release;
+    in
+    builtins.substring 0 (len - 1) raw_release; # Drop the trailing newline.
+
   swift_sources_6_2 = builtins.fromJSON (
     builtins.readFile ../development/compilers/swift/sources-6.2.json
   );
@@ -111,7 +118,7 @@ makeScopeWithSplicing' {
     self:
     {
       stdenv = clangStdenv;
-      swift_release = "6.2.4";
+      inherit swift_release;
     }
     // lib.optionalAttrs config.allowAliases {
       # Compatibility aliases for the old Swift packaging.
