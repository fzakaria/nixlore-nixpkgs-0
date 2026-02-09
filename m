From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/25] mozart-binary: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 01:51:14 +0000
Message-ID: <488549.patch.3b3cb64ddafd@nixpkgs.nixlore.dev>
In-Reply-To: <488549@nixpkgs.nixlore.dev>
References: <488549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488549/commits/3b3cb64ddafd44fe35c5e5da58f4667df8865203
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mozart/binary.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/mozart/binary.nix b/pkgs/development/compilers/mozart/binary.nix
index a19aac53d5de..382cb2fa6cfd 100644
--- a/pkgs/development/compilers/mozart/binary.nix
+++ b/pkgs/development/compilers/mozart/binary.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
     tk-8_5
   ];
 
-  TK_LIBRARY = "${tk-8_5}/lib/tk8.5";
+  env.TK_LIBRARY = "${tk-8_5}/lib/tk8.5";
 
   nativeBuildInputs = [ makeWrapper ];
 
