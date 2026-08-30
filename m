From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.u-msgpack-python: move glibcLocales to nativeCheckInputs
Date: Sun, 30 Aug 2026 09:44:16 +0000
Message-ID: <557953.patch.fdac96840e4e@nixpkgs.nixlore.dev>
In-Reply-To: <557953@nixpkgs.nixlore.dev>
References: <557953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557953/commits/fdac96840e4e3f9dedaaeb389be508a83a07547a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/u-msgpack-python/default.nix            | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/u-msgpack-python/default.nix b/pkgs/development/python-modules/u-msgpack-python/default.nix
index 4aca2aee4f57..0d0d8d7a090b 100644
--- a/pkgs/development/python-modules/u-msgpack-python/default.nix
+++ b/pkgs/development/python-modules/u-msgpack-python/default.nix
@@ -23,9 +23,10 @@ buildPythonPackage (finalAttrs: {
 
   env.LC_ALL = "en_US.UTF-8";
 
-  buildInputs = [ glibcLocales ];
-
-  nativeCheckInputs = [ unittestCheckHook ];
+  nativeCheckInputs = [
+    glibcLocales
+    unittestCheckHook
+  ];
 
   pythonImportsCheck = [ "umsgpack" ];
 
