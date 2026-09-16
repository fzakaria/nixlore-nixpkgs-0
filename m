From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passff-host: fetch pass executable by lib.getExe
Date: Wed, 16 Sep 2026 17:15:22 +0000
Message-ID: <563970.patch.08b72d06195b@nixpkgs.nixlore.dev>
In-Reply-To: <563970@nixpkgs.nixlore.dev>
References: <563970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563970/commits/08b72d06195b45ee0f6809c978c8f720e70dcf9a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This trivially adds support for `passff-host.override { pass = passage; }`
and `passff-host.override { pass = gopass; }`. Upstream recently added
support for alternative implementations, which just changes the pass
binary being called [1].

[1] https://codeberg.org/PassFF/passff-host/commit/ec10f9c1539d95a0b3bc793f86234f5ac31e22d7
---
 pkgs/by-name/pa/passff-host/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/passff-host/package.nix b/pkgs/by-name/pa/passff-host/package.nix
index 2e61d58efe72..72c4cffe5555 100644
--- a/pkgs/by-name/pa/passff-host/package.nix
+++ b/pkgs/by-name/pa/passff-host/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [ "VERSION=${finalAttrs.version}" ];
 
   postPatch = ''
-    sed -i 's#COMMAND = "pass"#COMMAND = "${pass}/bin/pass"#' src/passff.py
+    sed -i 's#COMMAND = "pass"#COMMAND = "${lib.getExe pass}"#' src/passff.py
   '';
 
   installPhase = ''
