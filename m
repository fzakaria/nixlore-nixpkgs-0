From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpress_*: use cacert bundle instead of vendored bundle
Date: Tue, 20 Oct 2026 22:34:52 +0000
Message-ID: <576581.patch.df4c03f75412@nixpkgs.nixlore.dev>
In-Reply-To: <576581@nixpkgs.nixlore.dev>
References: <576581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576581/commits/df4c03f75412c0f8a624d9512e231fee73b9f705
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to: https://github.com/NixOS/nixpkgs/issues/576541

(cherry picked from commit d305233a9b6e1acc118fc94772db64a83e61cdac)
---
 pkgs/servers/web-apps/wordpress/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/web-apps/wordpress/generic.nix b/pkgs/servers/web-apps/wordpress/generic.nix
index a3c16a3349ff..3eaa048d1d27 100644
--- a/pkgs/servers/web-apps/wordpress/generic.nix
+++ b/pkgs/servers/web-apps/wordpress/generic.nix
@@ -6,6 +6,7 @@
   fetchurl,
   nixosTests,
   writeScript,
+  cacert,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/wordpress
     cp -r . $out/share/wordpress
 
+    rm $out/share/wordpress/wp-includes/certificates/ca-bundle.crt
+    ln -s ${cacert}/etc/ssl/certs/ca-no-trust-rules-bundle.crt $out/share/wordpress/wp-includes/certificates/ca-bundle.crt
+
     runHook postInstall
   '';
 
