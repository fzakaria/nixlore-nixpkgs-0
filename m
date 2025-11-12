From: "whispers" <dawnofmidnight@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arti: enable `full` feature flag
Date: Wed, 12 Nov 2025 13:08:30 +0000
Message-ID: <460918.patch.b88fa69cbae2@nixpkgs.nixlore.dev>
In-Reply-To: <460918@nixpkgs.nixlore.dev>
References: <460918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460918/commits/b88fa69cbae2767f934f4e151599b4d8a6add4f8
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `full` feature flag includes all stable and non-conflicting arti
feature flags. Upstream notes that the primary downsides are increased
memory usage during build and an increased binary size, both of which
are acceptable for the nixpkgs.

Some tests enabled by this feature flag do fail due to security checks
that are incompatible with the nixpkgs build sandbox, so those do need
to be disabled.
---
 pkgs/by-name/ar/arti/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/ar/arti/package.nix b/pkgs/by-name/ar/arti/package.nix
index ab14bea8ac15..29daefe4e94e 100644
--- a/pkgs/by-name/ar/arti/package.nix
+++ b/pkgs/by-name/ar/arti/package.nix
@@ -39,9 +39,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "arti"
   ];
 
+  # `full` includes all stable and non-conflicting feature flags. the primary
+  # downsides are increased binary size and memory usage for building, but
+  # those are acceptable for nixpkgs
+  buildFeatures = [ "full" ];
+
+  # several tests under `full` require access to internal types, which are
+  # currently marked as experimental for public usage.
+  checkFeatures = [
+    "full"
+    "experimental-api"
+  ];
+
   checkFlags = [
     # problematic test that hangs the build
     "--skip=reload_cfg::test::watch_single_file"
+
+    # some of the cli tests attempt to validate that the filesystem and build
+    # is securely configured, which is somewhat broken by the nix build sandbox
+    "--skip=cli_tests"
   ];
 
   nativeInstallCheckInputs = [
