From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dezoomify-rs: fix `checkPhase` with `sandbox=relaxed` on Darwin
Date: Tue, 22 Jul 2025 06:23:53 +0000
Message-ID: <427356.patch.5fa00b8f2783@nixpkgs.nixlore.dev>
In-Reply-To: <427356@nixpkgs.nixlore.dev>
References: <427356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427356/commits/5fa00b8f2783f7455b16296a5d8c36d0a1eb1757
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hyper uses SystemConfiguration.framework to read the system proxies on
macOS [1]. Allow the corresponding Mach service in the sandbox profile
to allow the tests (which use reqwest and hyper) to pass.

[1]: https://gist.github.com/al3xtjames/c6d1cbf5b4dd41cd7054f6fd81545a8a
---
 pkgs/by-name/de/dezoomify-rs/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/dezoomify-rs/package.nix b/pkgs/by-name/de/dezoomify-rs/package.nix
index 45c636578044..14557cfd0adb 100644
--- a/pkgs/by-name/de/dezoomify-rs/package.nix
+++ b/pkgs/by-name/de/dezoomify-rs/package.nix
@@ -31,11 +31,11 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-Jh1a5DW25a4wzuZbOAoTn/crp/ioLsmq3jDiqIctCCM=";
 
-  checkFlags = [
-    # Tests failing due to networking errors in Nix build environment
-    "--skip=local_generic_tiles"
-    "--skip=custom_size_local_zoomify_tiles"
-  ];
+  # hyper uses SystemConfiguration.framework to read system proxy settings.
+  # Allow access to the Mach service to prevent the tests from failing.
+  sandboxProfile = ''
+    (allow mach-lookup (global-name "com.apple.SystemConfiguration.configd"))
+  '';
 
   meta = {
     description = "Zoomable image downloader for Google Arts & Culture, Zoomify, IIIF, and others";
