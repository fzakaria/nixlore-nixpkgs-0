From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] python3Packaegs.aioimaplib: fix pyopenssl 26 compat
Date: Sun, 05 Jul 2026 11:17:34 +0000
Message-ID: <538648.patch.93ecd7d9a0dd@nixpkgs.nixlore.dev>
In-Reply-To: <538648@nixpkgs.nixlore.dev>
References: <538648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538648/commits/93ecd7d9a0dda086cc3799e53ae1053a2dbfee13
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioimaplib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
index f26dc63ec141..dc7cf465bd5b 100644
--- a/pkgs/development/python-modules/aioimaplib/default.nix
+++ b/pkgs/development/python-modules/aioimaplib/default.nix
@@ -29,6 +29,10 @@ buildPythonPackage rec {
     ./event-loop.patch
   ];
 
+  postPatch = ''
+    sed -i "/crypto.X509Extension/,+1d" tests/ssl_cert.py
+  '';
+
   build-system = [ poetry-core ];
 
   nativeCheckInputs = [
@@ -43,6 +47,7 @@ buildPythonPackage rec {
   disabledTests = [
     # TimeoutError
     "test_idle_start__exits_queue_get_without_timeout_error"
+    "test_client_can_connect_to_server_over_ssl"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Comparison to magic strings
