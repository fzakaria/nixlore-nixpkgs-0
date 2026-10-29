From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Pacakges.pip-tools: Ignore failling tests
Date: Thu, 29 Oct 2026 13:35:00 +0000
Message-ID: <580509.patch.9db53d1df765@nixpkgs.nixlore.dev>
In-Reply-To: <580509@nixpkgs.nixlore.dev>
References: <580509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580509/commits/9db53d1df76537730999e1d2ad5b5dd2acf3d3e1
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests fail because the vendored pip packages that we don't use have
laxer deprecation warnings, ignore them.
---
 pkgs/development/python-modules/pip-tools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
index 8333ed9f316e..e15852bc8ed3 100644
--- a/pkgs/development/python-modules/pip-tools/default.nix
+++ b/pkgs/development/python-modules/pip-tools/default.nix
@@ -89,6 +89,8 @@ buildPythonPackage (finalAttrs: {
     "test_no_candidates"
     "test_no_candidates_pre"
     "test_failure_of_legacy_resolver_prompts_for_backtracking"
+    # Fails due to dprecation warnings that are different when pip modules are devendored
+    "test_no_warnings"
   ];
 
   pythonImportsCheck = [ "piptools" ];
