From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.httpx-auth: fix tests with pyjwt 2.11+
Date: Fri, 29 May 2026 07:13:20 +0000
Message-ID: <525453.patch.513eab96e017@nixpkgs.nixlore.dev>
In-Reply-To: <525453@nixpkgs.nixlore.dev>
References: <525453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525453/commits/513eab96e01721834ae3ddf63ade767aed8d0da8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92bb21a2e8844d54e159b067872730ae53d5e73c)
---
 pkgs/development/python-modules/httpx-auth/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/httpx-auth/default.nix b/pkgs/development/python-modules/httpx-auth/default.nix
index beb1ee9db360..9a8a27956598 100644
--- a/pkgs/development/python-modules/httpx-auth/default.nix
+++ b/pkgs/development/python-modules/httpx-auth/default.nix
@@ -39,6 +39,11 @@ buildPythonPackage rec {
     time-machine
   ];
 
+  pytestFlags = [
+    # tests use a 6-byte HMAC key; pyjwt 2.11+ warns and upstream sets filterwarnings=error.
+    "-Wignore::jwt.warnings.InsecureKeyLengthWarning"
+  ];
+
   pythonImportsCheck = [ "httpx_auth" ];
 
   __darwinAllowLocalNetworking = true;
