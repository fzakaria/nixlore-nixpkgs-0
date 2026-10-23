From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.polygon3: don't disable tests
Date: Fri, 23 Oct 2026 14:57:35 +0000
Message-ID: <577909.patch.27e92e251dc3@nixpkgs.nixlore.dev>
In-Reply-To: <577909@nixpkgs.nixlore.dev>
References: <577909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577909/commits/27e92e251dc332dfc3545bb573e0e3dd35f33990
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The malloc error that required them to be disabled previously doesn't
seem to be a problem on more recent Python versions.
---
 pkgs/development/python-modules/polygon3/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/polygon3/default.nix b/pkgs/development/python-modules/polygon3/default.nix
index 0fdc3f35afa5..e4ee78a286fd 100644
--- a/pkgs/development/python-modules/polygon3/default.nix
+++ b/pkgs/development/python-modules/polygon3/default.nix
@@ -27,12 +27,6 @@ buildPythonPackage {
     hash = "sha256-jXtjEzjWwMoVgrHWsK8brSN6TQRxIPRjUaRiLBXYLcI=";
   };
 
-  # malloc error on running the tests
-  #  python3.10(30620,0x115b74600) malloc: *** error for object 0x10d6db580: pointer being freed was not allocated
-  # > python3.10(30620,0x115b74600) malloc: *** set a breakpoint in malloc_error_break to debug
-  # > /nix/store/vbi8rnz0k3jyh4h4g16bbkchdd8mnxw7-setuptools-check-hook/nix-support/setup-hook: line 4: 30620 Abort trap: 6           /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/bin/python3.10 nix_run_setup test
-  doCheck = false;
-
   meta = {
     description = "Polygon is a python package that handles polygonal shapes in 2D";
     homepage = "https://github.com/jraedler/Polygon3";
