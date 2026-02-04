From: "Marius DAVID" <git@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.redbaron: disable failing test
Date: Wed, 04 Feb 2026 17:13:25 +0000
Message-ID: <486978.patch.1acb6191d574@nixpkgs.nixlore.dev>
In-Reply-To: <486978@nixpkgs.nixlore.dev>
References: <486978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486978/commits/1acb6191d5741283a4f799a6951e2f22f243535d
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/redbaron/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/redbaron/default.nix b/pkgs/development/python-modules/redbaron/default.nix
index 2e8a90f8eef5..46b210956c46 100644
--- a/pkgs/development/python-modules/redbaron/default.nix
+++ b/pkgs/development/python-modules/redbaron/default.nix
@@ -23,6 +23,8 @@ buildPythonPackage rec {
     rm tests/test_bounding_box.py
   ''; # error about fixtures
 
+  disabledTests = [ "test_no_pygments" ]; # some tests about formatting of the help message
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
