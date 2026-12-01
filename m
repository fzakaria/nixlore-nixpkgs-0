From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tornado: 6.5.8 -> 6.6.1 (#585518)
Date: Tue, 01 Dec 2026 16:08:09 +0000
Message-ID: <596160.patch.a4d6bb91d592@nixpkgs.nixlore.dev>
In-Reply-To: <596160@nixpkgs.nixlore.dev>
References: <596160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596160/commits/a4d6bb91d592fe88229cdb20012e5c9438c7817c
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.tornadoweb.org/en/stable/releases/v6.6.0.html
Changelog: https://www.tornadoweb.org/en/stable/releases/v6.6.1.html

Fixes CVE-2026-123534 (GHSA-v8g8-cp5j-42fg).

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/tornado/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
index d0c3fb6f34bd..43b6c15355fc 100644
--- a/pkgs/development/python-modules/tornado/default.nix
+++ b/pkgs/development/python-modules/tornado/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tornado";
-  version = "6.5.8";
+  version = "6.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tornadoweb";
     repo = "tornado";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BwthRtaZReFNQQTm2ZOx1i074lO9WuVl9WgX/M+4FEc=";
+    hash = "sha256-zLPHjXsOq6ukwbbiN3983mecv+qUQgqZwI+Y5xMZEx4=";
   };
 
   build-system = [ setuptools ];
@@ -37,6 +37,15 @@ buildPythonPackage (finalAttrs: {
   # To allow tests to pass on slower/high-load machines
   env.ASYNC_TEST_TIMEOUT = 30;
 
+  # Since 6.6, tests fail on any unexpected log output. Upstream's test runner
+  # (tornado/test/runtests.py) silences the access log; do the same under pytest.
+  preCheck = ''
+    cat > conftest.py <<'EOF'
+    import logging
+    logging.getLogger("tornado.access").setLevel(logging.CRITICAL)
+    EOF
+  '';
+
   disabledTestPaths = [
     # additional tests that have extra dependencies, run slowly, or produce more output than a simple pass/fail
     # https://github.com/tornadoweb/tornado/blob/v6.2.0/maint/test/README
