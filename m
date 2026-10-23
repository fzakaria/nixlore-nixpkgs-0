From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supertuxkart: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 11:33:47 +0000
Message-ID: <577798.patch.86431c7a1b65@nixpkgs.nixlore.dev>
In-Reply-To: <577798@nixpkgs.nixlore.dev>
References: <577798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577798/commits/86431c7a1b65ea05c2f0d1051571259b1214b681
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/su/supertuxkart/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/supertuxkart/package.nix b/pkgs/by-name/su/supertuxkart/package.nix
index 2a80bf75c6c3..1d488138765c 100644
--- a/pkgs/by-name/su/supertuxkart/package.nix
+++ b/pkgs/by-name/su/supertuxkart/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchsvn,
+  cacert,
   cmake,
   pkg-config,
   makeWrapper,
@@ -108,7 +109,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-include stdexcept"
   ];
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postInstall = ''
+    rm $out/share/supertuxkart/data/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/supertuxkart/data/cacert.pem
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     app=$out/Applications/SuperTuxKart.app
 
     mkdir -p "$out"/{bin,Applications}
