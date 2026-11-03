From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bind: respect NIX_BUILD_CORES in checkPhase
Date: Tue, 03 Nov 2026 08:30:30 +0000
Message-ID: <582586.patch.84161d511b38@nixpkgs.nixlore.dev>
In-Reply-To: <582586@nixpkgs.nixlore.dev>
References: <582586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582586/commits/84161d511b38ce79579fd76e372f3314e6445f34
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ISC_TASK_WORKERS is read by bind
[here](https://gitlab.isc.org/isc-projects/bind9/-/blob/769c3fb93a0a06b2f1f44b5156c4f7e52f57ef78/tests/isc/doh_test.c#L289)
and defaults to all available CPUs if unset.

some of these tests are quite heavy, so it's nice to have
`nix-build -A bind --cores 8` actually use only 8 cores instead of
loading all available cores.
---
 pkgs/by-name/bi/bind/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bi/bind/package.nix b/pkgs/by-name/bi/bind/package.nix
index bfdc26b7ef63..eaa7a28e9094 100644
--- a/pkgs/by-name/bi/bind/package.nix
+++ b/pkgs/by-name/bi/bind/package.nix
@@ -119,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmocka
   ];
   preCheck = ''
+    export ISC_TASK_WORKERS=$NIX_BUILD_CORES
     # skip timezone-related tests, they are flaky inside the nix sandbox
     sed -i '/^ISC_TEST_ENTRY(isc_time_formatISO8601L/d' tests/isc/time_test.c
     sed -i '/^ISC_TEST_ENTRY(isc_time_formattimestamp_test/d' tests/isc/time_test.c
