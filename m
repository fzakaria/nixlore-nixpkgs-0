From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/51] unbound: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:59 +0000
Message-ID: <488870.patch.c568c9d65cd4@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/c568c9d65cd4f8e09fc6a7a9e13f394160c15201
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unbound/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index dc8c7879d523..2cb8ab3ac1bd 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -147,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-libhiredis=${hiredis}"
   ];
 
-  PROTOC_C = lib.optionalString withDNSTAP "${protobufc}/bin/protoc-c";
+  env.PROTOC_C = lib.optionalString withDNSTAP "${protobufc}/bin/protoc-c";
 
   # Remove references to compile-time dependencies that are included in the configure flags
   postConfigure =
