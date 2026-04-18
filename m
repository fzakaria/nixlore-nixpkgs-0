From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.i3ipc: fix darwin tests
Date: Sat, 18 Apr 2026 23:43:46 +0000
Message-ID: <511267.patch.aa511fdc6c4b@nixpkgs.nixlore.dev>
In-Reply-To: <511267@nixpkgs.nixlore.dev>
References: <511267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511267/commits/aa511fdc6c4bb06c1f7d70fa874b60c772a3b85f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/i3ipc/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
index 32eab47c531d..cde46e5c7bce 100644
--- a/pkgs/development/python-modules/i3ipc/default.nix
+++ b/pkgs/development/python-modules/i3ipc/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   coreutils,
   setuptools,
   python-xlib,
@@ -29,6 +30,13 @@ buildPythonPackage rec {
   };
 
   patches = [
+    # Upstream fix for short reads on the asyncio command socket.
+    # This fixes darwin tests.
+    (fetchpatch {
+      url = "https://github.com/altdesktop/i3ipc-python/commit/2e6533e8df42c124f2cb10677dbb3639745a6610.patch";
+      hash = "sha256-DjJrMLPL1hbufukaWOiC3Utyw2nXs9y7SCKML9DP71g=";
+    })
+
     # Upstream expects a very old version of pytest-asyncio. This patch correctly
     # decorates async fixtures using pytest-asyncio and configures `loop_scope`
     # where needed.
