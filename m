From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsncd: Skip some tests on big-endian
Date: Sat, 19 Jul 2025 20:05:15 +0000
Message-ID: <426747.patch.bb28c3b512ca@nixpkgs.nixlore.dev>
In-Reply-To: <426747@nixpkgs.nixlore.dev>
References: <426747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426747/commits/bb28c3b512ca11a6a9f596aec25c01b7e28ede21
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsncd/package.nix | 34 +++++++++++++++++++------------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ns/nsncd/package.nix b/pkgs/by-name/ns/nsncd/package.nix
index a39f21e3d9ec..7618db6a9df4 100644
--- a/pkgs/by-name/ns/nsncd/package.nix
+++ b/pkgs/by-name/ns/nsncd/package.nix
@@ -25,19 +25,27 @@ rustPlatform.buildRustPackage {
   useFetchCargoVendor = true;
   cargoHash = "sha256-9M8Y0WwXFlrpRleSQPYDpnjNnxKGvrtO6Istl9qM30M=";
 
-  checkFlags = [
-    # Relies on the test environment to be able to resolve "localhost"
-    # on IPv4. That's not the case in the Nix sandbox somehow. Works
-    # when running cargo test impurely on a (NixOS|Debian) machine.
-    "--skip=ffi::test_gethostbyname2_r"
-
-    # Relies on /etc/services to be present?
-    "--skip=handlers::test::test_handle_getservbyname_name"
-    "--skip=handlers::test::test_handle_getservbyname_name_proto"
-    "--skip=handlers::test::test_handle_getservbyport_port"
-    "--skip=handlers::test::test_handle_getservbyport_port_proto"
-    "--skip=handlers::test::test_handle_getservbyport_port_proto_aliases"
-  ];
+  checkFlags =
+    [
+      # Relies on the test environment to be able to resolve "localhost"
+      # on IPv4. That's not the case in the Nix sandbox somehow. Works
+      # when running cargo test impurely on a (NixOS|Debian) machine.
+      "--skip=ffi::test_gethostbyname2_r"
+
+      # Relies on /etc/services to be present?
+      "--skip=handlers::test::test_handle_getservbyname_name"
+      "--skip=handlers::test::test_handle_getservbyname_name_proto"
+      "--skip=handlers::test::test_handle_getservbyport_port"
+      "--skip=handlers::test::test_handle_getservbyport_port_proto"
+      "--skip=handlers::test::test_handle_getservbyport_port_proto_aliases"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isBigEndian [
+      # Expected serialisation output in tests doesn't account for endianness differences
+      # https://github.com/twosigma/nsncd/issues/160
+      "--skip=handlers::test::test_hostent_serialization"
+      "--skip=handlers::test::test_innetgroup_serialization_in_group"
+      "--skip=handlers::test::test_netgroup_serialization"
+    ];
 
   meta = with lib; {
     description = "Name service non-caching daemon";
