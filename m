From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] faraday-agent-dispatcher: replace python-owasp-zap-v2.4 with zaproxy
Date: Thu, 20 Aug 2026 00:02:38 +0000
Message-ID: <554529.patch.02fabdea9d48@nixpkgs.nixlore.dev>
In-Reply-To: <554529@nixpkgs.nixlore.dev>
References: <554529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554529/commits/02fabdea9d488cdaffbe07ccb61c0c254cec86b9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faraday-agent-dispatcher/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fa/faraday-agent-dispatcher/package.nix b/pkgs/by-name/fa/faraday-agent-dispatcher/package.nix
index 7229bcf79d0a..a8db879395c6 100644
--- a/pkgs/by-name/fa/faraday-agent-dispatcher/package.nix
+++ b/pkgs/by-name/fa/faraday-agent-dispatcher/package.nix
@@ -26,14 +26,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "python-socketio"
   ];
 
-  pythonRemoveDeps = [
-    "python-owasp-zap-v2.4"
-  ];
+  pythonRemoveDeps = [ "python-owasp-zap-v2.4" ];
 
   build-system = with python3.pkgs; [ setuptools-scm ];
 
-  nativeBuildInputs = with python3.pkgs; [ python-owasp-zap-v2-4 ];
-
   dependencies = with python3.pkgs; [
     aiohttp
     click
@@ -43,13 +39,13 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     psutil
     pytenable
     python-gvm
-    python-owasp-zap-v2-4
     python-socketio
     pyyaml
     requests
     requests-ratelimiter
     syslog-rfc5424-formatter
     websockets
+    zaproxy
   ];
 
   nativeCheckInputs = with python3.pkgs; [
