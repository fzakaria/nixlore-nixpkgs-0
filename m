From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.btsmarthub-devicelist: migrate to pyproject
Date: Tue, 02 Jun 2026 22:17:53 +0000
Message-ID: <527318.patch.ffd6df8706fb@nixpkgs.nixlore.dev>
In-Reply-To: <527318@nixpkgs.nixlore.dev>
References: <527318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527318/commits/ffd6df8706fbf9ed01fab720b6a61155f60f0102
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/btsmarthub-devicelist/default.nix       | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/btsmarthub-devicelist/default.nix b/pkgs/development/python-modules/btsmarthub-devicelist/default.nix
index 9d4e290b4b78..8549dc57909f 100644
--- a/pkgs/development/python-modules/btsmarthub-devicelist/default.nix
+++ b/pkgs/development/python-modules/btsmarthub-devicelist/default.nix
@@ -5,11 +5,12 @@
   pytestCheckHook,
   requests,
   responses,
+  setuptools,
 }:
 buildPythonPackage rec {
   pname = "btsmarthub-devicelist";
   version = "0.2.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jxwolstenholme";
@@ -18,7 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-7ncxCpY+A2SuSFa3k21QchrmFs1dPRUMb1r1z/laa6M=";
   };
 
-  propagatedBuildInputs = [ requests ];
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
 
   nativeCheckInputs = [
     responses
