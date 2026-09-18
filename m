From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpond: fix build on darwin
Date: Fri, 18 Sep 2026 00:32:29 +0000
Message-ID: <564386.patch.ee98360b03fb@nixpkgs.nixlore.dev>
In-Reply-To: <564386@nixpkgs.nixlore.dev>
References: <564386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564386/commits/ee98360b03fbfacf780c8d198302f875ea7db74f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpond/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cp/cpond/package.nix b/pkgs/by-name/cp/cpond/package.nix
index 733478e6ecdf..dc05f8ec9556 100644
--- a/pkgs/by-name/cp/cpond/package.nix
+++ b/pkgs/by-name/cp/cpond/package.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation {
 
   postPatch = ''
     substituteInPlace Makefile \
+      --replace-fail "gcc" "$CC" \
       --replace-fail '$(eflags)$(ncursesw_macros)' '$(eflags) $(ncursesw_macros)'
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
