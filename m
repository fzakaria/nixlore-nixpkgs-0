From: "abc12345d" <44512722+abc12345d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitpulsar: use system oniguruma and use vendored libgit2
Date: Wed, 18 Nov 2026 22:08:06 +0000
Message-ID: <590102.patch.9bd1e5ffe7b9@nixpkgs.nixlore.dev>
In-Reply-To: <590102@nixpkgs.nixlore.dev>
References: <590102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590102/commits/9bd1e5ffe7b94291184fcb015158098ea28066a0
X-GitHub-Login: abc12345d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitpulsar/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gi/gitpulsar/package.nix b/pkgs/by-name/gi/gitpulsar/package.nix
index 788bc16b57e0..a4080bff458b 100644
--- a/pkgs/by-name/gi/gitpulsar/package.nix
+++ b/pkgs/by-name/gi/gitpulsar/package.nix
@@ -12,6 +12,7 @@
   git,
   openssl,
   nix-update-script,
+  oniguruma,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -41,6 +42,7 @@ rustPlatform.buildRustPackage rec {
     cairo
     pango
     openssl
+    oniguruma
   ];
 
   doCheck = false;
@@ -61,6 +63,11 @@ rustPlatform.buildRustPackage rec {
     )
   '';
 
+  # libgit2-sys 0.17 needs libgit2 1.8, nixpkgs has 1.9: use the bundled copy
+  preBuild = ''
+    export LIBGIT2_NO_VENDOR=0
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
