From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.scipp: fix 2 upstream issues
Date: Tue, 28 Jul 2026 10:42:45 +0000
Message-ID: <546622.patch.b9cb9b6704be@nixpkgs.nixlore.dev>
In-Reply-To: <546622@nixpkgs.nixlore.dev>
References: <546622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546622/commits/b9cb9b6704be72137b14a542a635122a193deaa4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/scipp/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/python-modules/scipp/default.nix b/pkgs/development/python-modules/scipp/default.nix
index f6f3c0e99dde..e4aa6780b342 100644
--- a/pkgs/development/python-modules/scipp/default.nix
+++ b/pkgs/development/python-modules/scipp/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   scikit-build-core,
@@ -48,6 +49,21 @@ buildPythonPackage rec {
     tag = version;
     hash = "sha256-Jbp7dOEAnXe9kBcYt35iC01i6FnZkFY5n9okGCeuuL4=";
   };
+
+  patches = [
+    # Fixes pytest deprecation failure:
+    # https://github.com/scipp/scipp/pull/3907
+    (fetchpatch {
+      url = "https://github.com/scipp/scipp/commit/b3ad0c15e565737595f405b1d7bd1258b7bed422.patch";
+      hash = "sha256-zxcZzuZMdm9WUKXPc8q2KkB+nCS8j+jZjfZAnLiGv6c=";
+    })
+    # Fixes Numpy related issue observed in tests:
+    # https://github.com/scipp/scipp/pull/3920
+    (fetchpatch {
+      url = "https://github.com/scipp/scipp/commit/217b3baaf0696b12e39511d51a5d5270722ec48a.patch";
+      hash = "sha256-jVzayIkJq93nwtmbpDQ5kcirtpLZqua6KRXY/eN3fQg=";
+    })
+  ];
   env = {
     SKIP_REMOTE_SOURCES = "true";
   };
