From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fex: use packaging for aarch64_fit_native.py
Date: Fri, 10 Jul 2026 21:22:57 +0000
Message-ID: <540511.patch.67e429d2fd4a@nixpkgs.nixlore.dev>
In-Reply-To: <540511@nixpkgs.nixlore.dev>
References: <540511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540511/commits/67e429d2fd4a84d461f19dfa6c8be607d0d5a918
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build's Python env only provided setuptools for the pkg_resources fallback
in Scripts/aarch64_fit_native.py, but modern setuptools / Python 3.14 no longer
ship pkg_resources and packaging was never added, so configure aborted at
string(STRIP ...) (CMakeLists.txt:494). Use packaging, which the script prefers;
libclang (thunk generator) is unchanged.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/fe/fex/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index 046ced1cb339..ea2f4eece6da 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -185,7 +185,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     llvmPackages.bintools
     (python3.withPackages (
       pythonPackages: with pythonPackages; [
-        setuptools
+        packaging
         libclang
       ]
     ))
