From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.gstools-cython: 1.1.0 -> 1.2.0
Date: Mon, 19 Jan 2026 03:09:21 +0000
Message-ID: <481510.patch.b79018ef5b12@nixpkgs.nixlore.dev>
In-Reply-To: <481510@nixpkgs.nixlore.dev>
References: <481510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481510/commits/b79018ef5b126659399ddc880bd66ada579298cc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gstools-cython/default.nix            | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/gstools-cython/default.nix b/pkgs/development/python-modules/gstools-cython/default.nix
index 62da676f50be..962e6565d0e0 100644
--- a/pkgs/development/python-modules/gstools-cython/default.nix
+++ b/pkgs/development/python-modules/gstools-cython/default.nix
@@ -13,21 +13,16 @@
 
 buildPythonPackage rec {
   pname = "gstools-cython";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GeoStat-Framework";
     repo = "GSTools-Cython";
     tag = "v${version}";
-    hash = "sha256-Kzn/ThLjTGy3ZYIkTwCV1wi22c7rWo4u/L3llppC6wQ=";
+    hash = "sha256-D5oOSOVfmwAOF7MYpMmOMXIS82NJeztRJh4sDXS+Ouc=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "Cython>=3.0.10,<3.1.0" "Cython>=3.1.0,<4.0.0"
-  '';
-
   build-system = [
     cython
     extension-helpers
