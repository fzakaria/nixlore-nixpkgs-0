From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-check: disable racy test
Date: Thu, 26 Nov 2026 00:47:16 +0000
Message-ID: <593368.patch.9b517d2f7705@nixpkgs.nixlore.dev>
In-Reply-To: <593368@nixpkgs.nixlore.dev>
References: <593368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593368/commits/9b517d2f770502c01124d24f6a5486e85f2dba39
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-check/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-check/default.nix b/pkgs/development/python-modules/pytest-check/default.nix
index 6e7a12a32423..59c37c9cc7af 100644
--- a/pkgs/development/python-modules/pytest-check/default.nix
+++ b/pkgs/development/python-modules/pytest-check/default.nix
@@ -43,6 +43,8 @@ buildPythonPackage (finalAttrs: {
     # Fails on output differences
     "test_raises_custom_msg"
     "test_message"
+    # assert {} == {3: 3, 5: 5} (a/k/a racy)
+    "test_concurrent_check_failures_are_tracked_per_thread"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError: assert '99' not in '===========...============'
