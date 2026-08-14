From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qcodes: ignore PendingDeprecationWarning
Date: Fri, 14 Aug 2026 21:33:27 +0000
Message-ID: <552796.patch.022da8ed2bb9@nixpkgs.nixlore.dev>
In-Reply-To: <552796@nixpkgs.nixlore.dev>
References: <552796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552796/commits/022da8ed2bb90cdce389f4c8628cdf13ce3aba22
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an issue for distribution, but rather a signal to the developer
---
 pkgs/development/python-modules/qcodes/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/qcodes/default.nix b/pkgs/development/python-modules/qcodes/default.nix
index 37712459da21..3e5b86d0e0ef 100644
--- a/pkgs/development/python-modules/qcodes/default.nix
+++ b/pkgs/development/python-modules/qcodes/default.nix
@@ -168,6 +168,8 @@ buildPythonPackage (finalAttrs: {
     # `JUPYTER_PLATFORM_DIRS=1` and then run `jupyter --paths`.
     # The use of platformdirs will be the default in `jupyter_core` v6
     "-Wignore::DeprecationWarning"
+    # impending matplotlib deprecation, does not block distribution
+    "-Wignore::PendingDeprecationWarning"
   ];
 
   disabledTestPaths = [
