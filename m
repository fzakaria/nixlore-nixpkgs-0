From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.scikits-odes-daepack: fix build with gcc15
Date: Mon, 20 Apr 2026 09:02:39 +0000
Message-ID: <511691.patch.66e5611b2e4e@nixpkgs.nixlore.dev>
In-Reply-To: <511691@nixpkgs.nixlore.dev>
References: <511691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511691/commits/66e5611b2e4eb4b2adc211679447ddc5fd5db916
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikits-odes-daepack/default.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/scikits-odes-daepack/default.nix b/pkgs/development/python-modules/scikits-odes-daepack/default.nix
index 228f1c007e7e..83b4f1776b77 100644
--- a/pkgs/development/python-modules/scikits-odes-daepack/default.nix
+++ b/pkgs/development/python-modules/scikits-odes-daepack/default.nix
@@ -30,6 +30,9 @@ buildPythonPackage rec {
   # no tests
   doCheck = false;
 
+  # https://github.com/bmcage/odes/pull/204
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   meta = scikits-odes-core.meta // {
     description = "Wrapper around daepack";
     homepage = "https://github.com/bmcage/odes/blob/master/packages/scikits-odes-daepack";
