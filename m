From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/swanctl: fix the cert and cacert options
Date: Thu, 05 Mar 2026 08:22:41 +0000
Message-ID: <496812.patch.ba944f68df29@nixpkgs.nixlore.dev>
In-Reply-To: <496812@nixpkgs.nixlore.dev>
References: <496812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496812/commits/ba944f68df29fdaf460f9ab96f0945e8ebfbd79d
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The function `mkPostfixedAttrsOfParams` was used to define these
options while in the strongsan documentation, their structure is
pretty similar to the `local` and `remote` options which are defined
with `mkPrefixedAttrsOfParams`:

In https://github.com/strongswan/strongswan/blob/6856bfe5bc4ad47914c03febb4d69d1e1b549f17/src/swanctl/swanctl.opt,
they are defined such as:

- connections.<conn>.local<suffix>.cert<suffix>
- connections.<conn>.remote<suffix>.cacert<suffix>

Since `mkPostfixedAttrsOfParams` is no longer used, it is removed.
---
 .../strongswan-swanctl/param-constructors.nix     | 15 ---------------
 .../strongswan-swanctl/swanctl-params.nix         |  6 +++---
 2 files changed, 3 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix b/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix
index 82b38d18c639..47311ce567e9 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix
@@ -149,19 +149,4 @@ rec {
       paramsToRenderedStrings prefixedAttrs (mapAttrs (_n: _v: p) prefixedAttrs);
   };
 
-  mkPostfixedAttrsOfParams = params: description: {
-    _type = "param";
-    option = mkOption {
-      type = types.attrsOf (types.submodule { options = paramsToOptions params; });
-      default = { };
-      description = description;
-    };
-    render =
-      postfix: attrs:
-      let
-        postfixedAttrs = mapAttrs' (name: nameValuePair "${name}-${postfix}") attrs;
-      in
-      paramsToRenderedStrings postfixedAttrs (mapAttrs (_n: _v: params) postfixedAttrs);
-  };
-
 }
diff --git a/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix b/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
index 2da955cc07bd..f17d36341e1d 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
@@ -433,7 +433,7 @@ in
                 located, the first certificate is used.
               '';
 
-              cert = mkPostfixedAttrsOfParams certParams ''
+              cert = mkPrefixedAttrsOfParams certParams ''
                 Section for a certificate candidate to use for
                 authentication. Certificates in certs are transmitted as binary blobs,
                 these sections offer more flexibility.
@@ -568,7 +568,7 @@ in
                 or an absolute path.
               '';
 
-              cert = mkPostfixedAttrsOfParams certParams ''
+              cert = mkPrefixedAttrsOfParams certParams ''
                 Section for a certificate candidate to use for
                 authentication. Certificates in certs are transmitted as binary blobs,
                 these sections offer more flexibility.
@@ -590,7 +590,7 @@ in
                 swanctl `x509ca` directory or an absolute path.
               '';
 
-              cacert = mkPostfixedAttrsOfParams certParams ''
+              cacert = mkPrefixedAttrsOfParams certParams ''
                 Section for a CA certificate to accept for authentication. Certificates
                 in cacerts are transmitted as binary blobs, these sections offer more
                 flexibility.
