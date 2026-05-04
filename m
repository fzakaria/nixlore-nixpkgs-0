From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bpython: fix build
Date: Mon, 04 May 2026 14:11:03 +0000
Message-ID: <516519.patch.6fe81a7ff56b@nixpkgs.nixlore.dev>
In-Reply-To: <516519@nixpkgs.nixlore.dev>
References: <516519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516519/commits/6fe81a7ff56bd1f78d69a0ea285300ff07a81f5c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bpython/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/bpython/default.nix b/pkgs/development/python-modules/bpython/default.nix
index d71befaa6011..13e98aea9132 100644
--- a/pkgs/development/python-modules/bpython/default.nix
+++ b/pkgs/development/python-modules/bpython/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   curtsies,
   cwcwidth,
   greenlet,
@@ -29,6 +30,14 @@ buildPythonPackage rec {
     hash = "sha256-NmWM0fdzS9n5FSnNJOCdS1JE5ZHrmJXqCuHa54rT8GU=";
   };
 
+  patches = [
+    # This should be removed in the next release.
+    (fetchpatch {
+      url = "https://github.com/bpython/bpython/commit/870e81cb5a6860f1ba15744c81b97f71467eedf9.patch";
+      hash = "sha256-z55EkLT51ulz/V3XgjP1cbQza9ztb5YHu1UlXlbaWTQ=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail 'version = "unknown"' 'version = "${version}"'
