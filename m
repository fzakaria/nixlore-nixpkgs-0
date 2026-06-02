From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] python3Packages.httpx-auth: fix tests with pyjwt 2.11+
Date: Tue, 02 Jun 2026 09:54:11 +0000
Message-ID: <527071.patch.eac8eda2bf1d@nixpkgs.nixlore.dev>
In-Reply-To: <527071@nixpkgs.nixlore.dev>
References: <527071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527071/commits/eac8eda2bf1d0bf1f5921dc76a66629ad5eff552
X-GitHub-Login: MachXNU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
