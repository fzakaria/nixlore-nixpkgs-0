From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntpd-rs: skip tests depending on timestamped certs
Date: Wed, 18 Mar 2026 03:48:25 +0000
Message-ID: <500917.patch.3cfdfeabb3e7@nixpkgs.nixlore.dev>
In-Reply-To: <500917@nixpkgs.nixlore.dev>
References: <500917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500917/commits/3cfdfeabb3e765c7dedd83b247b17b12d160765d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These cause consistent test failures when the bundled certs happen to
expire. Upstream's response (so far) is to simply bump the expiration
date of these certs by another year, so it's probably best to just avoid
these until a more permanent solution is found

(cherry picked from commit 1c55bd150229154bbae38d9718900c1d96e774a5)
---
 pkgs/by-name/nt/ntpd-rs/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
index eb77c2b3fb2a..29cd663a8f8f 100644
--- a/pkgs/by-name/nt/ntpd-rs/package.nix
+++ b/pkgs/by-name/nt/ntpd-rs/package.nix
@@ -29,6 +29,28 @@ rustPlatform.buildRustPackage rec {
     installShellFiles
   ];
 
+  # These fail based on timestamp issues with bundled certificates
+  # See https://github.com/NixOS/nixpkgs/issues/497682 & https://github.com/pendulum-project/ntpd-rs/pull/2133
+  checkFlags = [
+    "--skip=daemon::keyexchange::tests::key_exchange_connection_limiter"
+    "--skip=daemon::keyexchange::tests::key_exchange_roundtrip_with_port_server"
+    "--skip=daemon::ntp_source::tests::test_deny_stops_poll"
+    "--skip=daemon::ntp_source::tests::test_timeroundtrip"
+    "--skip=daemon::server::tests::test_server_serves"
+    "--skip=nts::tests::test_key_exchange_roundtrip_no_cookies"
+    "--skip=nts::tests::test_keyexchange_fixed_key_no_permission"
+    "--skip=nts::tests::test_keyexchange_roundtrip_fixed_key"
+    "--skip=nts::tests::test_keyexchange_roundtrip_fixed_key_keep_alive"
+    "--skip=nts::tests::test_keyexchange_roundtrip_fixed_key_no_permit"
+    "--skip=nts::tests::test_keyexchange_roundtrip_no_proto_overlap"
+    "--skip=nts::tests::test_keyexchange_roundtrip_no_upgrade_possible"
+    "--skip=nts::tests::test_keyexchange_roundtrip_supports"
+    "--skip=nts::tests::test_keyexchange_roundtrip_upgrading"
+    "--skip=nts::tests::test_keyexchange_roundtrip_v4"
+    "--skip=nts::tests::test_keyexchange_roundtrip_v5"
+    "--skip=nts::tests::test_keyexchange_supports_no_permission"
+  ];
+
   postPatch = ''
     substituteInPlace utils/generate-man.sh \
       --replace-fail 'utils/pandoc.sh' 'pandoc'
