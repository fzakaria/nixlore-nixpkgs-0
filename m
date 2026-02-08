From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] cgt-calc: relax yfinance dependency too
Date: Sun, 08 Feb 2026 09:03:06 +0000
Message-ID: <488256.patch.602119658a37@nixpkgs.nixlore.dev>
In-Reply-To: <488256@nixpkgs.nixlore.dev>
References: <488256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488256/commits/602119658a37af65e4640f95b8bbb92b6f0689ed
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgt-calc/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cg/cgt-calc/package.nix b/pkgs/by-name/cg/cgt-calc/package.nix
index 5e3a468d83f5..f15ae683158e 100644
--- a/pkgs/by-name/cg/cgt-calc/package.nix
+++ b/pkgs/by-name/cg/cgt-calc/package.nix
@@ -27,9 +27,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
-    # The built wheel holds an upper bound requirement for the version of this
-    # dependenceis, while pyproject.toml doesn't.
+    # The built wheel holds an upper bound requirement for the version of these
+    # dependenceis, while pyproject.toml doesn't. Upstream's `uv.lock` even
+    # uses yfinance 1.2.0 . See:
+    # https://github.com/KapJI/capital-gains-calculator/pull/744
     "defusedxml"
+    "yfinance"
   ];
 
   build-system = with python3Packages; [
