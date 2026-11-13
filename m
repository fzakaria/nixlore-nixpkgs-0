From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bind: respect NIX_BUILD_CORES in checkPhase
Date: Fri, 13 Nov 2026 13:24:51 +0000
Message-ID: <587676.patch.30d2c4a72fbc@nixpkgs.nixlore.dev>
In-Reply-To: <587676@nixpkgs.nixlore.dev>
References: <587676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587676/commits/30d2c4a72fbc2edfb421f2037afd25a8ce0757ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ISC_TASK_WORKERS is read by bind
[here](https://gitlab.isc.org/isc-projects/bind9/-/blob/769c3fb93a0a06b2f1f44b5156c4f7e52f57ef78/tests/isc/doh_test.c#L289)
and defaults to all available CPUs if unset.

some of these tests are quite heavy, so it's nice to have
`nix-build -A bind --cores 8` actually use only 8 cores instead of
loading all available cores.

(cherry picked from commit 84161d511b38ce79579fd76e372f3314e6445f34)
---
 pkgs/by-name/bi/bind/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bi/bind/package.nix b/pkgs/by-name/bi/bind/package.nix
index c025e1ff16f5..ba4c793ea44e 100644
--- a/pkgs/by-name/bi/bind/package.nix
+++ b/pkgs/by-name/bi/bind/package.nix
@@ -117,6 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmocka
   ];
   preCheck = ''
+    export ISC_TASK_WORKERS=$NIX_BUILD_CORES
     # skip timezone-related tests, they are flaky inside the nix sandbox
     sed -i '/^ISC_TEST_ENTRY(isc_time_formatISO8601L/d' tests/isc/time_test.c
     sed -i '/^ISC_TEST_ENTRY(isc_time_formattimestamp_test/d' tests/isc/time_test.c
