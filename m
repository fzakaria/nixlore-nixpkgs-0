From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] shadow: enable strictDeps
Date: Mon, 23 Nov 2026 02:56:56 +0000
Message-ID: <591949.patch.816070229def@nixpkgs.nixlore.dev>
In-Reply-To: <591949@nixpkgs.nixlore.dev>
References: <591949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591949/commits/816070229def1f972b955f3d786035e3c712d8b4
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ae8265880b97f578e0b14ccad8ad70a0da60679a)
---
 pkgs/by-name/sh/shadow/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index 5c3c506ca15f..8e7b96d1dcb9 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -68,6 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withLibbsd libbsd
   ++ lib.optional withTcb tcb;
 
+  strictDeps = true;
+
   patches = [
     # Don't set $PATH to /bin:/usr/bin but inherit the $PATH of the caller.
     ./keep-path.patch
