From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/51] rpcsvc-proto: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:52 +0000
Message-ID: <488870.patch.317f04017eb8@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/317f04017eb89adf247237f79457ee67a6c6e8ef
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcsvc-proto/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rp/rpcsvc-proto/package.nix b/pkgs/by-name/rp/rpcsvc-proto/package.nix
index 299172ab5949..770ebfc799b6 100644
--- a/pkgs/by-name/rp/rpcsvc-proto/package.nix
+++ b/pkgs/by-name/rp/rpcsvc-proto/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  RPCGEN_CPP = "${stdenv.cc.targetPrefix}cpp";
+  env.RPCGEN_CPP = "${stdenv.cc.targetPrefix}cpp";
 
   postPatch = ''
     # replace fallback cpp with the target prefixed cpp
