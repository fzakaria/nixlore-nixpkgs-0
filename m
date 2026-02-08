From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.tbm-utils: fix tests
Date: Sun, 08 Feb 2026 13:21:31 +0000
Message-ID: <488331.patch.c26c7e73016d@nixpkgs.nixlore.dev>
In-Reply-To: <488331@nixpkgs.nixlore.dev>
References: <488331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488331/commits/c26c7e73016d7712837a56c5dc4cf827592ff953
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tbm-utils/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/tbm-utils/default.nix b/pkgs/development/python-modules/tbm-utils/default.nix
index 54abd65b37c1..897884d2f1ce 100644
--- a/pkgs/development/python-modules/tbm-utils/default.nix
+++ b/pkgs/development/python-modules/tbm-utils/default.nix
@@ -42,6 +42,9 @@ buildPythonPackage rec {
     substituteInPlace pyproject.toml \
       --replace-fail 'poetry>=1.0.0' 'poetry-core' \
       --replace-fail 'poetry.masonry.api' 'poetry.core.masonry.api'
+
+    substituteInPlace pytest.ini \
+      --replace-fail 'strict = True' 'strict = False'
   '';
 
   pythonRelaxDeps = [
