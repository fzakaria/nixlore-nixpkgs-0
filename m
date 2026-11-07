From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitmproxy: 12.3.0 -> 12.3.1
Date: Sat, 07 Nov 2026 12:24:12 +0000
Message-ID: <584457.patch.88435c45d86e@nixpkgs.nixlore.dev>
In-Reply-To: <584457@nixpkgs.nixlore.dev>
References: <584457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584457/commits/88435c45d86eaeeaf4338b64b87c67cf52af81ab
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mitmproxy/default.nix      | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index de4750aad546..b8acdbcb99a2 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -10,6 +10,7 @@
   certifi,
   cryptography,
   fetchFromGitHub,
+  fetchpatch,
   flask,
   h11,
   h2,
@@ -40,16 +41,27 @@
 
 buildPythonPackage rec {
   pname = "mitmproxy";
-  version = "12.3.0";
+  version = "12.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mitmproxy";
     repo = "mitmproxy";
     tag = "v${version}";
-    hash = "sha256-jaXvXM87H3p4OIxAX5DlQzMjNmL8Jd/hpqOhQFp/4Hk=";
+    hash = "sha256-Hd8Nk9ycd74aXHodiPKMRGWArpduiAchtxscVZq4W1M=";
   };
 
+  patches = [
+    # Use mitmproxy's own TLS client in test_emudhra, CPython's ssl module rejects
+    # chains with compromised eMudhra intermediate keys since 3.13.18/3.14.10
+    # https://github.com/python/cpython/issues/160040
+    (fetchpatch {
+      name = "fix-test-emudhra.patch";
+      url = "https://github.com/mitmproxy/mitmproxy/commit/992052ee92d7ff4d240eafbe1afdf87c94b3f080.patch";
+      hash = "sha256-kxCt72m8G+yoAWe8xsXjt1U6B2Sh02u8MCFiqi18lng=";
+    })
+  ];
+
   # pins many dependencies way to strict
   pythonRelaxDeps = true;
 
@@ -133,6 +145,9 @@ buildPythonPackage rec {
     # fails in pytest asyncio internals
     "test_decorator"
     "test_exception_handler"
+    # RuntimeError: Event loop is closed
+    # relies on cleanup from tests deselected by test_errorcheck and test_order above
+    "test_emudhra_revocation_block"
   ];
 
   disabledTestPaths = [
