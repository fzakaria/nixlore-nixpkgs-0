From: "Hobr" <mail@hobr.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyiceberg: relax cachetools dependency
Date: Tue, 21 Jul 2026 13:59:44 +0000
Message-ID: <544231.patch.8857888b9f50@nixpkgs.nixlore.dev>
In-Reply-To: <544231@nixpkgs.nixlore.dev>
References: <544231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544231/commits/8857888b9f50b5f04808021c7a382aa94bf336c9
X-GitHub-Login: Hobr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyiceberg/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyiceberg/default.nix b/pkgs/development/python-modules/pyiceberg/default.nix
index bbe20d0dd4b3..48a61de54ec9 100644
--- a/pkgs/development/python-modules/pyiceberg/default.nix
+++ b/pkgs/development/python-modules/pyiceberg/default.nix
@@ -80,6 +80,8 @@ buildPythonPackage (finalAttrs: {
   env.CIBUILDWHEEL = "1";
 
   pythonRelaxDeps = [
+    # cachetools<7.0,>=5.5 not satisfied by version 7.1.4
+    "cachetools"
     # rich<15.0.0,>=10.11.0 not satisfied by version 15.0.0
     "rich"
   ];
