From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] faraday-agent-dispatcher: 3.4.2 -> 3.9.1
Date: Thu, 12 Mar 2026 22:03:33 +0000
Message-ID: <499385.patch.a6808eb627c6@nixpkgs.nixlore.dev>
In-Reply-To: <499385@nixpkgs.nixlore.dev>
References: <499385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499385/commits/a6808eb627c68209b5977e9945b5f53d1e47f02f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fa/faraday-agent-dispatcher/package.nix      | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/faraday-agent-dispatcher/package.nix b/pkgs/by-name/fa/faraday-agent-dispatcher/package.nix
index 08d8bf24d643..b371db2fd199 100644
--- a/pkgs/by-name/fa/faraday-agent-dispatcher/package.nix
+++ b/pkgs/by-name/fa/faraday-agent-dispatcher/package.nix
@@ -6,29 +6,36 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "faraday-agent-dispatcher";
-  version = "3.4.2";
+  version = "3.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "infobyte";
     repo = "faraday_agent_dispatcher";
     tag = finalAttrs.version;
-    hash = "sha256-Qr3ZGU4y7f6yHD78ecdv7a6IBFDpT+/4Yez0n/MenN0=";
+    hash = "sha256-uf1oXE8pFvIPTDgcHXRbZDz8NZn9NecPe1eYuYhb1Xw=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail '"pytest-runner",' ""
-  '';
+      --replace-fail '"pytest-runner",' ""  '';
 
   pythonRelaxDeps = [
     "python-socketio"
   ];
 
+  pythonRemoveDeps = [
+    "python-owasp-zap-v2.4"
+  ];
+
   build-system = with python3.pkgs; [
     setuptools-scm
   ];
 
+  nativeBuildInputs = [
+    python3.pkgs.python-owasp-zap-v2-4
+  ];
+
   dependencies = with python3.pkgs; [
     aiohttp
     click
@@ -42,6 +49,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     python-socketio
     pyyaml
     requests
+    requests-ratelimiter
     syslog-rfc5424-formatter
     websockets
   ];
