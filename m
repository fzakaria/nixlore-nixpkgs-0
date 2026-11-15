From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/tests/acl: fix postPatch failure
Date: Sun, 15 Nov 2026 18:51:26 +0000
Message-ID: <588700.patch.d74341dfddf4@nixpkgs.nixlore.dev>
In-Reply-To: <588700@nixpkgs.nixlore.dev>
References: <588700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588700/commits/d74341dfddf4d69c58e54fc0d8ac59e6733f7ec9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream commit f55ec6b2e6b9094414b41df67bd19cbbfd48e8be
changed `TEST_LOG_COMPILER` to `RUN_LOG_COMPILER`.

(cherry picked from commit bb2d59504e02d12ae2cfa6713083a7af9ca85776)
---
 nixos/tests/acl.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/acl.nix b/nixos/tests/acl.nix
index 189abc08f420..5f2b4e2b57fc 100644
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
