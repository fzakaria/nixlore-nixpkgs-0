From: "Willy Hille" <willy.hille@intenta.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mockfs: fix build
Date: Mon, 04 May 2026 13:11:23 +0000
Message-ID: <516509.patch.6f2584aad6c1@nixpkgs.nixlore.dev>
In-Reply-To: <516509@nixpkgs.nixlore.dev>
References: <516509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516509/commits/6f2584aad6c1ebc741249cae1f7d049aac3336db
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest.ini contents were imported to pyproject.toml upstream, but the package builds fine even without the patch
---
 pkgs/development/python-modules/mockfs/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/mockfs/default.nix b/pkgs/development/python-modules/mockfs/default.nix
index e7ff0b0c61fc..625324b2a34d 100644
--- a/pkgs/development/python-modules/mockfs/default.nix
+++ b/pkgs/development/python-modules/mockfs/default.nix
@@ -20,10 +20,6 @@ buildPythonPackage rec {
     hash = "sha256-fTN9HLzlVCn0O8nYy4UUM+JIsYJ3qDPw3h41yhcilJ8=";
   };
 
-  postPatch = ''
-    sed -i '/addopts/d' pytest.ini
-  '';
-
   nativeBuildInputs = [
     setuptools
     setuptools-scm
