From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resolvematrix: add updateScript
Date: Mon, 23 Nov 2026 03:19:39 +0000
Message-ID: <591954.patch.74df22f9a736@nixpkgs.nixlore.dev>
In-Reply-To: <591954@nixpkgs.nixlore.dev>
References: <591954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591954/commits/74df22f9a7362719e5c0b7945c4e5a6e0e32a5eb
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resolvematrix/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/resolvematrix/package.nix b/pkgs/by-name/re/resolvematrix/package.nix
index ad597fed6181..95981d6a367e 100644
--- a/pkgs/by-name/re/resolvematrix/package.nix
+++ b/pkgs/by-name/re/resolvematrix/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   aws-lc,
   pkg-config,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -31,6 +32,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-SewOK4bp58P4QW86ayF956nrfGVNJsz6DDQhXnoxVQw=";
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://forgejo.ellis.link/continuwuation/resolvematrix";
     description = "A tool providing the ability to resolve Matrix server-to-server endpoints from the server name";
