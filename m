From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] souffle: Use lib.getDev
Date: Tue, 14 Jul 2026 23:01:22 +0000
Message-ID: <541984.patch.0a042e7459eb@nixpkgs.nixlore.dev>
In-Reply-To: <541984@nixpkgs.nixlore.dev>
References: <541984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541984/commits/0a042e7459eb374dd65b09ba47d0c8a1a0433558
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/souffle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/souffle/package.nix b/pkgs/by-name/so/souffle/package.nix
index 23b1935b68a0..df5acb20c7b7 100644
--- a/pkgs/by-name/so/souffle/package.nix
+++ b/pkgs/by-name/so/souffle/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     substituteInPlace "$out/bin/souffle-compile.py" \
         --replace-fail "-IPLACEHOLDER_FOR_INCLUDES_THAT_ARE_SET_BY_NIXPKGS" \
-                  "-I${ncurses.dev}/include -I${zlib.dev}/include -I${sqlite.dev}/include -I${libffi.dev}/include -I$out/include"
+                  "-I${lib.getDev ncurses}/include -I${lib.getDev zlib}/include -I${lib.getDev sqlite}/include -I${lib.getDev libffi}/include -I$out/include"
   '';
 
   outputs = [ "out" ];
