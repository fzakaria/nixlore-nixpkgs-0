From: =?utf-8?q?Alexandru_Scvor=C8=9Bov?= <code@scvalex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-tuwunel: build tests in debug profile
Date: Tue, 30 Jun 2026 19:55:06 +0000
Message-ID: <537165.patch.e193635f72d8@nixpkgs.nixlore.dev>
In-Reply-To: <537165@nixpkgs.nixlore.dev>
References: <537165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537165/commits/e193635f72d85c47544dc1c6b08de2f4a412c084
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24bb6a0c44cd68bae9b9ea6eee309d08cbcd6e0c)
---
 pkgs/by-name/ma/matrix-tuwunel/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
index a7e994ee4dd7..da864bca6838 100644
--- a/pkgs/by-name/ma/matrix-tuwunel/package.nix
+++ b/pkgs/by-name/ma/matrix-tuwunel/package.nix
@@ -150,6 +150,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libredirect.hook
   ];
 
+  # Make sure tuwunel doesn't try to write to arbitrary
+  # directories or have DNS timeouts during `cargo test`.
   preCheck =
     let
       fakeResolvConf = writeTextFile {
@@ -163,8 +165,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
       export NIX_REDIRECTS="/etc/resolv.conf=${fakeResolvConf}"
       export TUWUNEL_DATABASE_PATH="$(mktemp -d)/smoketest.db"
     '';
+
   doCheck = true;
 
+  # 2026-06-24: Tuwunel has 16 integration tests. Cargo turns each of these
+  # into a separate binary that links in all 110 MB worth of tuwunel.  Linking
+  # 16 big binaries like this takes a really long time and was causing Hydra
+  # to time out the build during `checkPhase`.  So, we run the checks in the
+  # "debug" profile.  This reduces the build+test time on my machine from
+  # 44min to 12min.
+  checkType = "debug";
+
   passthru = {
     rocksdb = rocksdb'; # make used rocksdb version available (e.g., for backup scripts)
     updateScript = nix-update-script { };
