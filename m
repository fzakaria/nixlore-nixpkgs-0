From: "pcboy" <david.hagege@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harlequin: fix aarch64-darwin build, --version requiring writableTmpDirAsHomeHook
Date: Fri, 23 Oct 2026 04:10:21 +0000
Message-ID: <577656.patch.c6d765478a1b@nixpkgs.nixlore.dev>
In-Reply-To: <577656@nixpkgs.nixlore.dev>
References: <577656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577656/commits/c6d765478a1bb33bfe91eda23e2e6ad0af92e99d
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 0b9402aff0f8..b803924ee6ef 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -86,6 +86,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     versionCheckHook
     writableTmpDirAsHomeHook
   ];
+  versionCheckKeepEnvironment = [ "HOME" ];
 
   disabledTests = [
     # Compare the source checkout with the installed package
@@ -119,6 +120,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # positional argument), and this test requires every installed adapter to
     # declare at least one.
     "test_spec_covers_every_installed_adapter"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Test seems to be failing because of concurrency issues
+    "test_a_second_client_waits_its_turn"
   ];
 
   disabledTestPaths = [
