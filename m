From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mise: use system aws-lc and zstd
Date: Sun, 01 Nov 2026 15:25:18 +0000
Message-ID: <581804.patch.8cf399e78c89@nixpkgs.nixlore.dev>
In-Reply-To: <581804@nixpkgs.nixlore.dev>
References: <581804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581804/commits/8cf399e78c898e29185e8b50641147100285d23e
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mise/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index be4b4cb7369a..7186953339d8 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -11,7 +11,9 @@
   direnv,
   git,
   pkg-config,
+  aws-lc,
   openssl,
+  zstd,
   cmake,
   cacert,
   tzdata,
@@ -42,7 +44,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+    zstd
+    openssl
+  ];
 
   postPatch = ''
     patchShebangs --build \
