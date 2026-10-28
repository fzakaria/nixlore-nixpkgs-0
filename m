From: "Jonas Gloning" <34194370+jonasgloning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] duckdb: fix unittest progress output exceeding Hydra log limit
Date: Wed, 28 Oct 2026 09:50:52 +0000
Message-ID: <579992.patch.4eb94438d0df@nixpkgs.nixlore.dev>
In-Reply-To: <579992@nixpkgs.nixlore.dev>
References: <579992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579992/commits/4eb94438d0dfbb671334bd56c3c6cc36cc4f317d
X-GitHub-Login: jonasgloning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckdb/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index 6958e97117f3..1618a8b0c8ec 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   ninja,
   openssl,
@@ -47,6 +48,19 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
   };
 
+  patches = [
+    # Fix uninitialized terminal width in the unittest progress reporter.
+    # It padded every progress line to a garbage width when stdin is not a TTY and
+    # blew up the build log past Hydra's limit.
+    # Patch is merged upstream and should be in DuckDB >=2.0.1
+    # https://github.com/NixOS/nixpkgs/issues/570642
+    # https://github.com/duckdb/duckdb/pull/27894
+    (fetchpatch2 {
+      url = "https://github.com/duckdb/duckdb/commit/95e44bf80b7306eac421a16b87507bdec5aa3321.patch?full_index=1";
+      hash = "sha256-aDGSpXsvOTz8ywsboSeeDDeKtEUOlt+CPsiJq6jrY70=";
+    })
+  ];
+
   outputs = [
     "out"
     "lib"
