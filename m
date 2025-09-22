From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/75] build-support/rust: lib.foldl -> lib.concatStringsSep
Date: Mon, 22 Sep 2025 23:31:44 +0000
Message-ID: <445357.patch.575e84658b77@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/575e84658b774871a08ae1d84a41811f0c2ad6e8
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-crate/configure-crate.nix          | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
index 872c0296c115..f4d4cd02c63b 100644
--- a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
@@ -39,9 +39,13 @@ let
   version_ = lib.splitString "-" crateVersion;
   versionPre = lib.optionalString (lib.tail version_ != [ ]) (lib.elemAt version_ 1);
   version = lib.splitVersion (lib.head version_);
-  rustcOpts = lib.foldl' (opts: opt: opts + " " + opt) (
-    if release then "-C opt-level=3" else "-C debuginfo=2"
-  ) ([ "-C codegen-units=${toString codegenUnits}" ] ++ extraRustcOptsForBuildRs);
+  rustcOpts = lib.concatStringsSep " " (
+    [
+      (if release then "-C opt-level=3" else "-C debuginfo=2")
+      "-C codegen-units=${toString codegenUnits}"
+    ]
+    ++ extraRustcOptsForBuildRs
+  );
   buildDeps = mkRustcDepArgs buildDependencies crateRenames;
   authors = lib.concatStringsSep ":" crateAuthors;
   optLevel = if release then 3 else 0;
