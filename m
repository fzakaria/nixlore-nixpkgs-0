From: "Alexander Bantyev" <balsoft@balsoft.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos.tests.acl: fix
Date: Sat, 14 Nov 2026 10:07:24 +0000
Message-ID: <588054.patch.d5cf7d1e2c32@nixpkgs.nixlore.dev>
In-Reply-To: <588054@nixpkgs.nixlore.dev>
References: <588054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588054/commits/d5cf7d1e2c32761d1a74d7b1d592037db6714e91
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the acl test: use the new RUN_LOG_COMPILER make variable, and fix
the permissions issue.
---
 nixos/tests/acl.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/acl.nix b/nixos/tests/acl.nix
index 189abc08f420..85126f1cbbd9 100644
--- a/nixos/tests/acl.nix
+++ b/nixos/tests/acl.nix
@@ -11,8 +11,8 @@ vmTools.runInLinuxVM (
     postPatch = old.postPatch or "" + ''
       # The runwrapper uses LD_PRELOAD to override available user/groups
       substituteInPlace Makefile.in --replace-fail \
-        'TEST_LOG_COMPILER = $(srcdir)/test/runwrapper' \
-        'TEST_LOG_COMPILER = $(srcdir)/test/run'
+        'RUN_LOG_COMPILER = $(srcdir)/test/runwrapper' \
+        'RUN_LOG_COMPILER = $(srcdir)/test/run'
     '';
     nativeCheckInputs = old.nativeCheckInputs or [ ] ++ [
       perl
@@ -23,6 +23,8 @@ vmTools.runInLinuxVM (
     preCheck = ''
       cp test/test.passwd /etc/passwd
       cp test/test.group /etc/group
+      # Make sure all users we `su` to can find the libs
+      chmod -R 777 .libs
     '';
     doCheck = true;
     outputs = [ "out" ];
