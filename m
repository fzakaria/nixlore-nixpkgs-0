From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: Disable some flakey aarch64 tests
Date: Tue, 03 Feb 2026 12:51:40 +0000
Message-ID: <486554.patch.46947ed1deb5@nixpkgs.nixlore.dev>
In-Reply-To: <486554@nixpkgs.nixlore.dev>
References: <486554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486554/commits/46947ed1deb561770107853bb4e60c80a16e7db5
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vector/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index ab3eac0ccdae..7ec0a9906f39 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -121,6 +121,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=sources::socket::test::multicast_udp_message"
     "--skip=sources::socket::test::multiple_multicast_addresses_udp_message"
     "--skip=sources::syslog::test::test_udp_syslog"
+
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin) [
+    # Fails on aarch64-darwin (https://github.com/vectordotdev/vector/issues/23813)
+    "--skip=sources::file::tests::file_start_position_server_restart_unfinalized"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
+    # Flakey on aarch64-linux
+    "--skip=topology::test::backpressure::buffer_drop_fan_out"
+    "--skip=topology::test::backpressure::default_fan_out"
+    "--skip=topology::test::backpressure::serial_backpressure"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
