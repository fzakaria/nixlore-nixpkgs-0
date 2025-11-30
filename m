From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy3Packages.fs: add missing required locale
Date: Sun, 30 Nov 2025 20:46:52 +0000
Message-ID: <466656.patch.db77461f8fac@nixpkgs.nixlore.dev>
In-Reply-To: <466656@nixpkgs.nixlore.dev>
References: <466656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466656/commits/db77461f8face83caf6cc942fc53a3fb8c58c15c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fs/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
index 70284bcf8f6a..ee0f0127f35c 100644
--- a/pkgs/development/python-modules/fs/default.nix
+++ b/pkgs/development/python-modules/fs/default.nix
@@ -4,6 +4,8 @@
   appdirs,
   buildPythonPackage,
   fetchPypi,
+  glibcLocales,
+  isPyPy,
   mock,
   psutil,
   pyftpdlib,
@@ -46,6 +48,9 @@ buildPythonPackage rec {
     mock
     psutil
     pytestCheckHook
+  ]
+  ++ lib.optionals isPyPy [
+    glibcLocales
   ];
 
   LC_ALL = "en_US.utf-8";
