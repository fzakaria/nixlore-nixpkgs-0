From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter324: drop
Date: Wed, 29 Oct 2025 12:14:12 +0000
Message-ID: <456062.rc2472767539@nixpkgs.nixlore.dev>
In-Reply-To: <456062.patch.149d268fc409@nixpkgs.nixlore.dev>
References: <456062@nixpkgs.nixlore.dev> <456062.patch.149d268fc409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456062#discussion_r2472767539
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix

Edit: please don't bother with it for now, likely this patch doesn't fix this issue.

Adding a patch for https://github.com/ente-io/ente/pull/7644/commits/75db9c2c45c59681711fa7ea095299cf37b37c4e should unblocks this package.

I tested it and I got the "session expired" message which gratefully instructed me to log in again without issues. But I cannot reproduce (even on 4.4.6-nightly) the initial issue, because I don't have that old ente-auth data directory.
```suggestion
    ./0001-disable-updates.patch
    # https://github.com/ente-io/ente/pull/7644/commits/75db9c2c45c59681711fa7ea095299cf37b37c4e
    ./fix-logins-disappearing.patch
```
fix-logins-disappearing.patch
```patch
From 75db9c2c45c59681711fa7ea095299cf37b37c4e Mon Sep 17 00:00:00 2001
From: Prateek Sunal <prtksunal@gmail.com>
Date: Wed, 29 Oct 2025 09:58:00 +0000
Subject: [PATCH] Fix auth app to send correct client_pkg header

The auth app was sending incorrect client_pkg values on Windows/Linux
platforms instead of "io.ente.auth".

Root Cause:
Before August 5, 2025, the auth app had its own PackageInfoUtil class that
hardcoded "io.ente.auth" for desktop platforms. When the network code was
refactored into the shared ente_network package (commit a7d0e2e), this
logic was lost, causing desktop builds to send incorrect package names.

Platform-specific behaviors:
- Linux: PackageInfo returns "ente_auth" from pubspec.yaml name field (via version.json)
- Windows: PackageInfo returns "Ente Auth" from Runner.rc InternalName field
- Android: Returns "io.ente.auth" (or with .independent/.debug suffixes)
- iOS: Returns "io.ente.auth"
- macOS: Returns "io.ente.auth.mac"

Changes:
- Added platform-specific logic in Network.init() to normalize "ente_auth"
  and "Ente Auth" to "io.ente.auth" on Windows/Linux only
- Added isEnteProduction() method to BaseConfiguration (matching Photos app
  naming convention) for cleaner production endpoint checking
- Added validation check for production endpoint that throws exception if
  package name doesn't start with "io.ente." after normalization
- This ensures any missed edge cases fail fast with clear error message
- Replicates the behavior from the old auth-specific PackageInfoUtil
- No changes needed in auth app or other apps
- Mobile platforms and macOS continue to work as expected

This ensures the server always receives "io.ente.auth" or acceptable variants,
never "ente_auth" or "Ente Auth".

Co-Authored-By: Claude <noreply@anthropic.com>
---
 .../configuration/lib/base_configuration.dart |  7 +++++
 packages/network/lib/network.dart      | 26 ++++++++++++++++++-
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/packages/configuration/lib/base_configuration.dart b/packages/configuration/lib/base_configuration.dart
index d934faea08e..00f9c3fa72a 100644
--- a/packages/configuration/lib/base_configuration.dart
+++ b/packages/configuration/lib/base_configuration.dart
@@ -280,6 +280,13 @@ class BaseConfiguration {
     return _preferences.getString(endPointKey) ?? endpoint;
   }
 
+  // isEnteProduction checks if the current endpoint is the default production
+  // endpoint. This is used to determine if the app is in production mode or
+  // not. The default production endpoint is set in the environment variable
+  bool isEnteProduction() {
+    return getHttpEndpoint() == kDefaultProductionEndpoint;
+  }
+
   Future<void> setHttpEndpoint(String endpoint) async {
     await _preferences.setString(endPointKey, endpoint);
     Bus.instance.fire(EndpointUpdatedEvent());
diff --git a/packages/network/lib/network.dart b/packages/network/lib/network.dart
index d36a3e721ba..257fd33d430 100644
--- a/packages/network/lib/network.dart
+++ b/packages/network/lib/network.dart
@@ -24,7 +24,31 @@ class Network {
     }
     final packageInfo = await PackageInfo.fromPlatform();
     final version = packageInfo.version;
-    final packageName = packageInfo.packageName;
+    String packageName = packageInfo.packageName;
+
+    // Fix package name for auth app on Windows/Linux only
+    // On Linux, packageInfo returns "ente_auth" from pubspec.yaml (via version.json)
+    // On Windows, packageInfo returns "Ente Auth" from Runner.rc InternalName field
+    // We need to normalize both to "io.ente.auth" to match Android/iOS/macOS
+    if (Platform.isWindows || Platform.isLinux) {
+      if (packageName == 'ente_auth' || packageName == 'Ente Auth') {
+        packageName = 'io.ente.auth';
+      }
+    }
+
+    // Validate package name for production endpoint
+    // This ensures we catch any edge cases where the package name is still incorrect
+    if (configuration.isEnteProduction()) {
+      if (!packageName.startsWith('io.ente.')) {
+        throw Exception(
+          'Invalid client package name "$packageName" for production endpoint. '
+          'Expected package name to start with "io.ente." but got "$packageName". '
+          'This indicates the package name normalization failed. '
+          'Please check the platform-specific configuration.',
+        );
+      }
+    }
+
     final endpoint = configuration.getHttpEndpoint();
 
     _dio = Dio(
```
Probably there's a better method to pull this patch, I tried this, but I'm not sure how to change `patchFlags = [ "-p1" ];` (or a -p2, -p3...) for only only this patch, as this would break `0001-disable-updates.patch`. And it seems like this is not passed to the builder of `ente-auth-4.4.6-nightly-package-config-with-root.json`.
```nix
    (fetchpatch {
      name = "fix-logins-disappearing.patch";
      url = "https://github.com/ente-io/ente/pull/7644/commits/75db9c2c45c59681711fa7ea095299cf37b37c4e.patch?full_index=1";
      hash = "sha256-YfoxvSp53tBm31VWXSLPgZ9H7oIc/HcD2th4jLcHYUY=";
    })
```
