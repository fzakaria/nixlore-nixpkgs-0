From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openldap: bump syncrepl test sleep timeouts
Date: Sun, 26 Apr 2026 19:03:29 +0000
Message-ID: <513765.patch.1243d130756d@nixpkgs.nixlore.dev>
In-Reply-To: <513765@nixpkgs.nixlore.dev>
References: <513765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513765/commits/1243d130756de1a4217785f89f34f6c5d2d64877
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The syncrepl test scripts (test017, test019, etc.) wait a fixed
$SLEEP1/$SLEEP2 interval for replication to catch up and then compare
provider/consumer databases once without retrying. On heavily loaded
or slower (e.g. i686-linux) builders the default 7s/15s is not always
enough, causing intermittent "provider and consumer databases differ"
failures.

Raise SLEEP1/SLEEP2 to 15s/30s, which the test suite already supports
via environment variables, instead of skipping individual tests.
---
 pkgs/by-name/op/openldap/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
index e40648724340..c9a6528b1546 100644
--- a/pkgs/by-name/op/openldap/package.nix
+++ b/pkgs/by-name/op/openldap/package.nix
@@ -124,6 +124,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     rm -f tests/scripts/test063-delta-multiprovider
 
+    # syncrepl tests wait a fixed $SLEEP1/$SLEEP2 and then compare once
+    # without retrying, which is flaky on heavily loaded builders
+    export SLEEP1=15 SLEEP2=30
+
     # https://bugs.openldap.org/show_bug.cgi?id=10009
     # can probably be re-added once https://github.com/cyrusimap/cyrus-sasl/pull/772
     # has made it to a release
