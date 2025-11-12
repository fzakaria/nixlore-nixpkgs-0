From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] jetbrains.{clion,rider,rust-rover}: patch new libssl and libcrypto versions
Date: Wed, 12 Nov 2025 11:40:34 +0000
Message-ID: <460906.patch.070f1d708c4c@nixpkgs.nixlore.dev>
In-Reply-To: <460906@nixpkgs.nixlore.dev>
References: <460906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460906/commits/070f1d708c4c2aaeb7948d5fc8b5b524d25a03c8
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index c88482fa86b1..917c037cc6db 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -175,7 +175,9 @@ let
       $out/*/plugins/*/bin/*/linux/*/lib/python3.8/lib-dynload/* |
     xargs patchelf \
       --replace-needed libssl.so.10 libssl.so \
+      --replace-needed libssl.so.1.1 libssl.so \
       --replace-needed libcrypto.so.10 libcrypto.so \
+      --replace-needed libcrypto.so.1.1 libcrypto.so \
       --replace-needed libcrypt.so.1 libcrypt.so \
       ${lib.optionalString stdenv.hostPlatform.isAarch "--replace-needed libxml2.so.2 libxml2.so"}
   '';
