From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shadow: enable strictDeps
Date: Mon, 31 Aug 2026 09:43:49 +0000
Message-ID: <558320.patch.ae8265880b97@nixpkgs.nixlore.dev>
In-Reply-To: <558320@nixpkgs.nixlore.dev>
References: <558320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558320/commits/ae8265880b97f578e0b14ccad8ad70a0da60679a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
