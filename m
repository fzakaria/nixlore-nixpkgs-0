From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioopenssl: fix tests
Date: Tue, 31 Mar 2026 17:44:26 +0000
Message-ID: <505411.patch.91481ecf4847@nixpkgs.nixlore.dev>
In-Reply-To: <505411@nixpkgs.nixlore.dev>
References: <505411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505411/commits/91481ecf4847f0ba1bc60650a4adada4abcaf9f8
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioopenssl/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/aioopenssl/default.nix b/pkgs/development/python-modules/aioopenssl/default.nix
index b69ba513263f..cb6336de2438 100644
--- a/pkgs/development/python-modules/aioopenssl/default.nix
+++ b/pkgs/development/python-modules/aioopenssl/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -34,6 +35,15 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  patches = [
+    # compatibility with python3.14: set a asyncio event loop for the unit tetsts
+    (fetchpatch {
+      name = "fix-asyncio-event-loop.patch";
+      url = "https://github.com/theobori/aioopenssl/commit/47b1a1e5593fd8c3f4dedcdbc68c17e83d5c88ec.patch";
+      hash = "sha256-XdoeWS5wqmGDWRObVpjcRLyN7SF2IdVmSAUBD7U4dfI=";
+    })
+  ];
+
   # Tests that fail in when built in the Darwin sandbox.
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # address already in use
