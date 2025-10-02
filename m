From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.agent-py: replace async-timeout with asyncio.timeout
Date: Thu, 02 Oct 2025 04:27:04 +0000
Message-ID: <447898.patch.b04fe73df609@nixpkgs.nixlore.dev>
In-Reply-To: <447898@nixpkgs.nixlore.dev>
References: <447898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447898/commits/b04fe73df609f3eb6974a11dc00c4bcb6ef7e1ce
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/agent-py/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/agent-py/default.nix b/pkgs/development/python-modules/agent-py/default.nix
index 915b80077d9e..a711fcc690cc 100644
--- a/pkgs/development/python-modules/agent-py/default.nix
+++ b/pkgs/development/python-modules/agent-py/default.nix
@@ -2,6 +2,7 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   lib,
   setuptools,
   pytestCheckHook,
@@ -19,6 +20,15 @@ buildPythonPackage rec {
     hash = "sha256-PP4gQ3AFYLJPUt9jhhiV9HkfBhIzd+JIsGpgK6FNmaE=";
   };
 
+  patches = [
+    # https://github.com/ispysoftware/agent-py/pull/4
+    (fetchpatch {
+      name = "replace-async-timeout-with-asyncio.timeout.patch";
+      url = "https://github.com/ispysoftware/agent-py/commit/2d7bcf46dce9bc733ce243858f0e91ced512c72d.patch";
+      hash = "sha256-G/C/e/F+xtUH+2a7mNhhKONqVjYvLHt5/I75WGafl0w=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [ aiohttp ];
