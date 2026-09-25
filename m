From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csol: fix build on darwin
Date: Fri, 25 Sep 2026 20:01:51 +0000
Message-ID: <566939.patch.697a238cab55@nixpkgs.nixlore.dev>
In-Reply-To: <566939@nixpkgs.nixlore.dev>
References: <566939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566939/commits/697a238cab550abe35eb9504aae4cb59440208d7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csol/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cs/csol/package.nix b/pkgs/by-name/cs/csol/package.nix
index 501aa1489ecc..300b251cfa9f 100644
--- a/pkgs/by-name/cs/csol/package.nix
+++ b/pkgs/by-name/cs/csol/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [ ncurses ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-D_DARWIN_C_SOURCE";
+
   postFixup = ''
     wrapProgram $out/bin/csol \
       --add-flags "-c $out/etc/xdg/csol/csolrc"
