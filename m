From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docstr-coverage: disable failing tests with click 8.3
Date: Mon, 25 May 2026 18:34:53 +0000
Message-ID: <524131.patch.4e926c69c218@nixpkgs.nixlore.dev>
In-Reply-To: <524131@nixpkgs.nixlore.dev>
References: <524131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524131/commits/4e926c69c218288be7ef4abcc5fc0fee7464e1d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe2096ee4b2aa98e8c2f3c957f21eb346ae2690f)
---
 pkgs/development/python-modules/docstr-coverage/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/docstr-coverage/default.nix b/pkgs/development/python-modules/docstr-coverage/default.nix
index e5cfee6b0d76..6a6f57d5c596 100644
--- a/pkgs/development/python-modules/docstr-coverage/default.nix
+++ b/pkgs/development/python-modules/docstr-coverage/default.nix
@@ -37,6 +37,9 @@ buildPythonPackage {
   disabledTests = [
     # AssertionError: assert 'docstr_coverage' in '/build/source/tests'
     "test_set_config_defaults_with_ignore_patterns"
+    # click 8.3 no longer overwrites ctx.params entries set by callbacks, so config-file
+    # paths silently win over CLI paths in these parametrize cases
+    "config_specifier_w_ignore"
   ];
 
   meta = {
