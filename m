From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.beetcamp: move beets dependency to `nativeBuildInputs`
Date: Tue, 23 Dec 2025 21:43:32 +0000
Message-ID: <473678.patch.a50d2a7f7cca@nixpkgs.nixlore.dev>
In-Reply-To: <473678@nixpkgs.nixlore.dev>
References: <473678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473678/commits/a50d2a7f7ccaa932926dfe28c0f5fdb121ac7c94
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make it possible to use `beetcamp` without setting
`dontUsePythonCatchConflicts = true` in an override.

See: https://github.com/NixOS/nixpkgs/pull/471166#discussion_r2642534939
---
 pkgs/development/python-modules/beetcamp/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/beetcamp/default.nix b/pkgs/development/python-modules/beetcamp/default.nix
index 1f6361274df6..5122d9932d0d 100644
--- a/pkgs/development/python-modules/beetcamp/default.nix
+++ b/pkgs/development/python-modules/beetcamp/default.nix
@@ -40,12 +40,15 @@ buildPythonPackage {
   ];
 
   dependencies = [
-    beets
     httpx
     packaging
     pycountry
   ];
 
+  nativeBuildInputs = [
+    beets
+  ];
+
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
     pytestCheckHook
