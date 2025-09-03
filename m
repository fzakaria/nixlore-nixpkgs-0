From: "netadr" <42688647+netadr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-fido2-hmac: fix darwin build
Date: Wed, 03 Sep 2025 01:36:35 +0000
Message-ID: <439759.patch.8f5afa55df53@nixpkgs.nixlore.dev>
In-Reply-To: <439759@nixpkgs.nixlore.dev>
References: <439759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439759/commits/8f5afa55df534694fa3a3c8548538f8d7e03d5e8
X-GitHub-Login: netadr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age-plugin-fido2-hmac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ag/age-plugin-fido2-hmac/package.nix b/pkgs/by-name/ag/age-plugin-fido2-hmac/package.nix
index 98285b117d45..979f359e6654 100644
--- a/pkgs/by-name/ag/age-plugin-fido2-hmac/package.nix
+++ b/pkgs/by-name/ag/age-plugin-fido2-hmac/package.nix
@@ -10,8 +10,8 @@
 let
   darwin_arch = if stdenv.hostPlatform.system == "aarch64-darwin" then "arm64" else "amd64";
   darwin_configure = ''
-    chmod -R +w vendor/github.com/keys-pub/go-libfido2
-    cat << EOF > vendor/github.com/keys-pub/go-libfido2/fido2_static_${darwin_arch}.go
+    chmod -R +w vendor/github.com/olastor/go-libfido2
+    cat << EOF > vendor/github.com/olastor/go-libfido2/fido2_static_${darwin_arch}.go
     package libfido2
 
     /*
