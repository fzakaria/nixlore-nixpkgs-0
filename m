From: "Ari Gato" <ar@is-a.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openldap: enable spasswd for sasl passthrough authentication
Date: Sun, 15 Feb 2026 15:49:39 +0000
Message-ID: <490720.patch.55d5a4fb1817@nixpkgs.nixlore.dev>
In-Reply-To: <490720@nixpkgs.nixlore.dev>
References: <490720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490720/commits/55d5a4fb18176341839d77d25baa5fb950453197
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change allows the use of sasl passthrough authentication in openldap,
specifically through `userPassword` attributes starting with `{SASL}` scheme.

This mechanism depends on cyrus_sasl, but the openldap package already has a
hard requirement on that.

See also:
https://www.openldap.org/doc/admin24/security.html#Pass-Through%20authentication
---
 pkgs/by-name/op/openldap/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
index c50d7b3bda3c..f049722dc550 100644
--- a/pkgs/by-name/op/openldap/package.nix
+++ b/pkgs/by-name/op/openldap/package.nix
@@ -77,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--enable-crypt"
     "--enable-overlays"
+    "--enable-spasswd"
     (lib.enableFeature withModules "argon2")
     (lib.enableFeature withModules "modules")
   ]
