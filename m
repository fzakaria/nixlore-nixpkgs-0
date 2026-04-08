From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.reactivex: support python 3.14
Date: Wed, 08 Apr 2026 17:17:00 +0000
Message-ID: <508007.patch.5aa30a84f6bd@nixpkgs.nixlore.dev>
In-Reply-To: <508007@nixpkgs.nixlore.dev>
References: <508007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508007/commits/5aa30a84f6bd6318a60ac4c1f82b4f836b7c9f30
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream PR: https://github.com/ReactiveX/RxPY/pull/728
---
 .../python-modules/reactivex/default.nix           | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/reactivex/default.nix b/pkgs/development/python-modules/reactivex/default.nix
index af91ed442274..84cb4db4283a 100644
--- a/pkgs/development/python-modules/reactivex/default.nix
+++ b/pkgs/development/python-modules/reactivex/default.nix
@@ -2,10 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   poetry-core,
   pytest-asyncio,
   pytestCheckHook,
-  pythonAtLeast,
   typing-extensions,
 }:
 
@@ -14,9 +14,6 @@ buildPythonPackage rec {
   version = "4.1.0";
   pyproject = true;
 
-  # https://github.com/ReactiveX/RxPY/issues/737
-  disabled = pythonAtLeast "3.14";
-
   src = fetchFromGitHub {
     owner = "ReactiveX";
     repo = "RxPY";
@@ -24,6 +21,15 @@ buildPythonPackage rec {
     hash = "sha256-napPfp72gqy43UmkPu1/erhjmJbZypHZQikmjIFVBqA=";
   };
 
+  patches = [
+    # Upstream PR: https://github.com/ReactiveX/RxPY/pull/728
+    (fetchpatch {
+      name = "python-3.14.patch";
+      url = "https://github.com/ReactiveX/RxPY/commit/78f4a594ca2b0e27ad93ec0e1b1c0d56d5d6540d.patch";
+      hash = "sha256-1GQm/4BTd5ZnIqfEUSb0Ja3w0y1R9EoFpzwua7gpIzo=";
+    })
+  ];
+
   build-system = [ poetry-core ];
 
   dependencies = [ typing-extensions ];
