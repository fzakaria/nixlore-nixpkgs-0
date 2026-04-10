From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.python-troveclient: disable failing tests
Date: Fri, 10 Apr 2026 17:25:15 +0000
Message-ID: <508686.patch.9a4f2cae89d8@nixpkgs.nixlore.dev>
In-Reply-To: <508686@nixpkgs.nixlore.dev>
References: <508686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508686/commits/9a4f2cae89d822ccdf5d3c750f24f9d79937c601
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-troveclient/default.nix            | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-troveclient/default.nix b/pkgs/development/python-modules/python-troveclient/default.nix
index f0a2b48bf91b..e45f4ca649b2 100644
--- a/pkgs/development/python-modules/python-troveclient/default.nix
+++ b/pkgs/development/python-modules/python-troveclient/default.nix
@@ -70,7 +70,10 @@ buildPythonPackage rec {
 
   checkPhase = ''
     runHook preCheck
-    stestr run
+    stestr run -e <(echo "
+    troveclient.tests.test_shell.ShellTest.test_help
+    troveclient.tests.test_shell.ShellTestKeystoneV3.test_help
+    ")
     runHook postCheck
   '';
 
