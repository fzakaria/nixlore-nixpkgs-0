From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] luna-soc: fix CSR register field collection on Python 3.14
Date: Sun, 03 Aug 2025 11:47:36 +0000
Message-ID: <430610.patch.615937a234bf@nixpkgs.nixlore.dev>
In-Reply-To: <430610@nixpkgs.nixlore.dev>
References: <430610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430610/commits/615937a234bff4436d917d01bbb80ef98db23ba0
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/luna-soc/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/luna-soc/default.nix b/pkgs/development/python-modules/luna-soc/default.nix
index 6501a47440c0..9c702bf0f72d 100644
--- a/pkgs/development/python-modules/luna-soc/default.nix
+++ b/pkgs/development/python-modules/luna-soc/default.nix
@@ -26,6 +26,14 @@ buildPythonPackage rec {
     substituteInPlace pyproject.toml \
       --replace-fail '"setuptools-git-versioning<2"' "" \
       --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
+
+    # Read CSR field annotations from the class, not the instance, so amaranth-soc
+    # works on Python 3.14 (PEP 649). https://github.com/greatscottgadgets/luna-soc/issues/48
+    substituteInPlace luna_soc/gateware/vendor/amaranth_soc/csr/reg.py \
+      --replace-fail 'if hasattr(self, "__annotations__"):' \
+                     'if getattr(type(self), "__annotations__", None):' \
+      --replace-fail 'filter_fields(self.__annotations__)' \
+                     'filter_fields(type(self).__annotations__)'
   '';
 
   build-system = [
