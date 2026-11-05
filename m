From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] openrct2: remove static library
Date: Thu, 05 Nov 2026 19:45:19 +0000
Message-ID: <583759.patch.3bcf0bd9fd38@nixpkgs.nixlore.dev>
In-Reply-To: <583759@nixpkgs.nixlore.dev>
References: <583759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583759/commits/3bcf0bd9fd384d592f6e4b007c033df553e232ea
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index 0c5fae97383e..d11a80e382e7 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -195,6 +195,8 @@ stdenv.mkDerivation (finalAttrs: {
       ''
     else
       ''
+        rm -r $out/lib
+
         wrapProgram $out/bin/openrct2 \
           --suffix PATH : ${lib.makeBinPath [ innoextract ]} \
           ${
