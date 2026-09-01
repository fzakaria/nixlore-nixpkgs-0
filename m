From: "Trung" <trungfinity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emborg: disable tests broken by borgbackup 1.4.5
Date: Tue, 01 Sep 2026 06:23:28 +0000
Message-ID: <558692.patch.34d4c1634514@nixpkgs.nixlore.dev>
In-Reply-To: <558692@nixpkgs.nixlore.dev>
References: <558692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558692/commits/34d4c163451425bdc5490edb41ebafb7b61e3516
X-GitHub-Login: trungfinity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

borgbackup >=1.4.5 no longer lists an empty directory
(tests/configs/subdir) among an archive's paths in `borg list`
output. This breaks test_emborg_api and four
test_emborg_with_configs cases, matching the same failures the
master borgbackup bump (#543360) already produced there.

Reproduced against upstream emborg v1.42's test suite with borg
1.4.4 (all pass) and 1.4.5 (these 5 fail) outside of Nix to confirm
this is a borgbackup behavior change rather than a build issue.

Not-cherry-picked-because: emborg is still failing on master after #543360; this only keeps release-26.05 green
---
 pkgs/development/python-modules/emborg/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/emborg/default.nix b/pkgs/development/python-modules/emborg/default.nix
index 223613f55988..f1060107eff3 100644
--- a/pkgs/development/python-modules/emborg/default.nix
+++ b/pkgs/development/python-modules/emborg/default.nix
@@ -56,6 +56,17 @@ buildPythonPackage rec {
     patchShebangs .
   '';
 
+  # borgbackup >=1.4.5 no longer lists an empty directory (tests/configs/subdir)
+  # among an archive's paths, which these tests assert on; same failures occur
+  # on master since borgbackup was bumped there in #543360.
+  disabledTests = [
+    "test_emborg_api"
+    "test_emborg_with_configs[93]"
+    "test_emborg_with_configs[94]"
+    "test_emborg_with_configs[95]"
+    "test_emborg_with_configs[96]"
+  ];
+
   pythonImportsCheck = [ "emborg" ];
 
   meta = {
