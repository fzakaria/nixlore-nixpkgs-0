From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portunus: fix tests under go 1.27
Date: Sun, 06 Dec 2026 23:10:18 +0000
Message-ID: <598497.patch.a07f9f7b499d@nixpkgs.nixlore.dev>
In-Reply-To: <598497@nixpkgs.nixlore.dev>
References: <598497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598497/commits/a07f9f7b499d468b20e1e626ad30fea637eaba5e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 156906eae7b9301818a710bb160e55b9b458a0a7)
---
 pkgs/by-name/po/portunus/go-1.27-compatibility.diff | 13 +++++++++++++
 pkgs/by-name/po/portunus/package.nix                |  9 ++++++++-
 2 files changed, 21 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/po/portunus/go-1.27-compatibility.diff

diff --git a/pkgs/by-name/po/portunus/go-1.27-compatibility.diff b/pkgs/by-name/po/portunus/go-1.27-compatibility.diff
new file mode 100644
index 000000000000..a6d38305969a
--- /dev/null
+++ b/pkgs/by-name/po/portunus/go-1.27-compatibility.diff
@@ -0,0 +1,13 @@
+diff --git a/internal/core/seed_test.go b/internal/core/seed_test.go
+index 1ff27fa..d5c33ed 100644
+--- a/internal/core/seed_test.go
++++ b/internal/core/seed_test.go
+@@ -316,7 +316,7 @@ func TestSeedParseAndValidationErrors(t *testing.T) {
+ 	// test a seed file with a malformatted command substitution
+ 	_, errs = ReadDatabaseSeed("fixtures/seed-parse-error-2.json", vcfg)
+ 	expectTheseErrors(t, errs,
+-		`while parsing fixtures/seed-parse-error-2.json: json: cannot unmarshal object into Go struct field UserSeed.users.password of type string`,
++		`while parsing fixtures/seed-parse-error-2.json: json: cannot unmarshal object into Go value of type string`,
+ 	)
+ 
+ 	// NOTE: We trust all other parse-level errors (e.g. GIDs/UIDs longer than 16
diff --git a/pkgs/by-name/po/portunus/package.nix b/pkgs/by-name/po/portunus/package.nix
index 3a737a142872..364dba5e872b 100644
--- a/pkgs/by-name/po/portunus/package.nix
+++ b/pkgs/by-name/po/portunus/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch,
   libxcrypt,
   nixosTests,
 }:
@@ -17,10 +18,16 @@ buildGoModule (finalAttrs: {
     hash = "sha256-PvsqI0kwO0pA2xOouI3DmhwzDCrtyBXCBXyWDy4bEmI=";
   };
 
-  buildInputs = [ libxcrypt ];
+  patches = [
+    # fix Go 1.27 compatibility
+    # loosely based on https://github.com/majewsky/portunus/commit/2b817f8accba569096973caef6e6ea40ba809a6e
+    ./go-1.27-compatibility.diff
+  ];
 
   vendorHash = null;
 
+  buildInputs = [ libxcrypt ];
+
   passthru.tests = { inherit (nixosTests) portunus; };
 
   meta = {
