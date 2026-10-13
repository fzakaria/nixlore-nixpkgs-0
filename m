From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dunamai: skip broken Git v3 tests
Date: Tue, 13 Oct 2026 21:57:22 +0000
Message-ID: <573791.patch.cb56df85d9a6@nixpkgs.nixlore.dev>
In-Reply-To: <573791@nixpkgs.nixlore.dev>
References: <573791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573791/commits/cb56df85d9a67e6c1e215b56e1dd4e1788ca9ec4
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the dunamai tests make assumptions about Git behaviour that
don't hold when Git has been compiled with breaking changes enabled
(i.e. the behaviour that will become mandatory in Git v3).  While we
wait for those tests to be fixed upstream, disable them in Nixpkgs if
the Git version in use has breaking changes enabled.

Fixes #571330.
---
 .../development/python-modules/dunamai/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/dunamai/default.nix b/pkgs/development/python-modules/dunamai/default.nix
index 9de31f0a3dd5..9ab41e93e5a0 100644
--- a/pkgs/development/python-modules/dunamai/default.nix
+++ b/pkgs/development/python-modules/dunamai/default.nix
@@ -47,6 +47,20 @@ buildPythonPackage rec {
   disabledTests = [
     # clones from github.com
     "test__version__from_git__shallow"
+  ]
+  # If Git has been compiled with breaking changes enabled, disable tests that
+  # are known to be broken in that environment while we wait for upstream
+  # fixes.
+  #
+  # https://github.com/mtkennerly/dunamai/issues/117
+  # https://github.com/NixOS/nixpkgs/issues/571330
+  ++ lib.optionals (builtins.elem "WITH_BREAKING_CHANGES=YesPlease" gitMinimal.makeFlags) [
+    "test__version__from_git__with_lightweight_tag"
+    "test__version__from_git__with_mixed_tags"
+    "test__version__from_git__with_nonchronological_commits"
+    "test__version__from_git__gitflow"
+    "test__version__from_git__exclude_decoration"
+    "test__version__from_git__broken_ref"
   ];
 
   pythonImportsCheck = [ "dunamai" ];
