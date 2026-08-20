From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spacy: speed up test execution with pytest-xdist
Date: Thu, 20 Aug 2026 03:50:52 +0000
Message-ID: <554578.patch.184f9b10bed5@nixpkgs.nixlore.dev>
In-Reply-To: <554578@nixpkgs.nixlore.dev>
References: <554578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554578/commits/184f9b10bed56a3b287c228fa0e713f4bd9c8ba6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From ~120.69s to ~45.70s
---
 pkgs/development/python-modules/spacy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index c77bc05697ba..1847d106c909 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -33,6 +33,7 @@
   spacy-lookups-data,
 
   # tests
+  pytest-xdist,
   pytestCheckHook,
   hypothesis,
   mock,
@@ -96,6 +97,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
+    pytest-xdist
     pytestCheckHook
     hypothesis
     mock
