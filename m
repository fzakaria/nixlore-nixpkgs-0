From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] swiftPackages.swift-toolchain: init at 6.4.2
Date: Tue, 08 Dec 2026 15:48:36 +0000
Message-ID: <599390.patch.bf8cdb1d6a5e@nixpkgs.nixlore.dev>
In-Reply-To: <599390@nixpkgs.nixlore.dev>
References: <599390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599390/commits/bf8cdb1d6a5e833121f525205d7454a19467f511
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package adds a toolchain for end-users to use. It is intended to
provide the same binaries as upstrema Swift distributions.

(cherry picked from commit d829dae73f3c7b7ff48a31187bd7089960efaa49)
---
 pkgs/top-level/aliases.nix        |  2 ++
 pkgs/top-level/swift-packages.nix | 15 +++++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b9510b739c30..05bb774f490e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -251,6 +251,8 @@ mapAliases {
   lua5 = lua5_5_compat; # Added 2026-10-03 preserve, reason: convenience
   luaPackages = lua55Packages; # Added 2026-10-03 preserve, reason: convenience
 
+  swift-toolchain = swiftPackages.swift-toolchain; # Added 2026-11-25 preserve, reason: end-user convenience
+
   # Various to preserve
   autoReconfHook = throw "You meant 'autoreconfHook', with a lowercase 'r'."; # preserve, reason: common typo
   elasticsearch7Plugins = elasticsearchPlugins; # preserve, reason: until v8
diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index 41d67256dc53..5fdbba495dae 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -263,6 +263,16 @@ makeScopeWithSplicing' {
   f = lib.extends autoCalledPackages (
     self:
     let
+      swift-toolchain = self.swift.override {
+        toolchain-name = "swift-toolchain";
+        enableClangTools = true;
+        enableLlvmTools = true;
+        enableDocC = true;
+        enableSourceKitLSP = true;
+        enableSwiftFormat = true;
+        enableSwiftPM = true;
+      };
+
       # Can’t be defined in `by-name` because it’s a function.
       swiftpmDepsUpdater =
         let
@@ -331,6 +341,11 @@ makeScopeWithSplicing' {
       inherit swiftpmDepsUpdater swift_release;
     }
     // lib.optionalAttrs config.allowAliases {
+      # swift-toolchain is deliberately omitted from the Swift package set to prevent its use inside Nixpkgs.
+      # It is intended for end users to have a complete toolchain similar to what they could download from swift.org.
+      # Packages in Nixpkgs should use the `swift` compiler and `swiftpm` or other build system packages as needed.
+      inherit swift-toolchain;
+
       # Compatibility aliases for the old Swift packaging.
       swift-unwrapped = lib.warnOnInstantiate "Swift is no longer wrapped. Use `swift` directly." self.swift;
       swiftNoSwiftDriver =
