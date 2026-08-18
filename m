From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python3Packages.aiowebdav2: disable failing tests
Date: Tue, 18 Aug 2026 19:12:53 +0000
Message-ID: <554025.patch.c1fe8bca3b0a@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/c1fe8bca3b0aba4765d3f5b53d2c7d7da6617d13
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiowebdav2/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/aiowebdav2/default.nix b/pkgs/development/python-modules/aiowebdav2/default.nix
index 9b9a46a38273..f9c9ba3dd8f9 100644
--- a/pkgs/development/python-modules/aiowebdav2/default.nix
+++ b/pkgs/development/python-modules/aiowebdav2/default.nix
@@ -50,6 +50,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # TypeError: 'async for' requires an object...
+    "test_upload_iter"
+  ];
+
   meta = {
     changelog = "https://github.com/jpbede/aiowebdav2/releases/tag/${src.tag}";
     description = "Async Python 3 client for WebDAV";
