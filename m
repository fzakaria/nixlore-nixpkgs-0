From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.threat9-test-bed: fix build for newer setuptools-scm
Date: Tue, 10 Nov 2026 00:11:13 +0000
Message-ID: <585793.patch.e676ef404ad6@nixpkgs.nixlore.dev>
In-Reply-To: <585793@nixpkgs.nixlore.dev>
References: <585793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585793/commits/e676ef404ad6c59321ec7005344bf65c7c1faade
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/threat9-test-bed/default.nix       | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/threat9-test-bed/default.nix b/pkgs/development/python-modules/threat9-test-bed/default.nix
index c9f4701ea23a..dfb5b77e4537 100644
--- a/pkgs/development/python-modules/threat9-test-bed/default.nix
+++ b/pkgs/development/python-modules/threat9-test-bed/default.nix
@@ -4,6 +4,7 @@
   click,
   faker,
   fetchFromGitHub,
+  fetchpatch,
   flask,
   gunicorn,
   pyopenssl,
@@ -26,7 +27,15 @@ buildPythonPackage rec {
     hash = "sha256-0YSjMf2gDdrvkDaT77iwfCkiDDXKHnZyI8d7JmBSuCg=";
   };
 
-  patches = [ ./asyncio-loop.patch ];
+  patches = [
+    ./asyncio-loop.patch
+    # https://github.com/threat9/threat9-test-bed/pull/25/
+    (fetchpatch {
+      name = "fix_write_to.patch";
+      url = "https://github.com/threat9/threat9-test-bed/commit/6dc75f0c1e42c69e3f948e16476803f9277454ea.patch";
+      hash = "sha256-g3XBWbDbwqajTgZjDe0CiSmYovbh5+JM/W2hLdpUvKM=";
+    })
+  ];
 
   build-system = [ setuptools-scm ];
 
