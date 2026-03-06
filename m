From: "Michael Rodler" <contact@f0rki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.habanero: adding missing dependency
Date: Fri, 06 Mar 2026 10:08:07 +0000
Message-ID: <497160.patch.a053f0a80a3d@nixpkgs.nixlore.dev>
In-Reply-To: <497160@nixpkgs.nixlore.dev>
References: <497160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497160/commits/a053f0a80a3d911369fe8475502b2d5aa539af18
X-GitHub-Login: f0rki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current version of habanero has two additional dependencies, that are
not listed in the nix derivation:
https://github.com/sckott/habanero/blob/v2.3.0/pyproject.toml#L20-L21
However, only the packaging dependency is actually used during runtime,
so we add this dependency to the nix derivation too.
---
 pkgs/development/python-modules/habanero/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/habanero/default.nix b/pkgs/development/python-modules/habanero/default.nix
index 5c922a00ce63..7bb3c32f7059 100644
--- a/pkgs/development/python-modules/habanero/default.nix
+++ b/pkgs/development/python-modules/habanero/default.nix
@@ -6,6 +6,7 @@
   httpx,
   tqdm,
   urllib3,
+  packaging,
   vcrpy,
   pytestCheckHook,
 }:
@@ -30,6 +31,7 @@ buildPythonPackage rec {
     httpx
     tqdm
     urllib3
+    packaging
   ];
 
   nativeCheckInputs = [
