From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype: fix build by pinning to nodejs_22
Date: Sun, 04 Jan 2026 16:34:01 +0000
Message-ID: <476895.patch.478ecd0c1c37@nixpkgs.nixlore.dev>
In-Reply-To: <476895@nixpkgs.nixlore.dev>
References: <476895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476895/commits/478ecd0c1c37064ba6b1d2cfd053fd4323807ccc
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/474535.
---
 pkgs/by-name/an/anytype/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index 45708a641bd2..ee14c33ed65f 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   buildNpmPackage,
+  nodejs_22,
   pkg-config,
   anytype-heart,
   libsecret,
@@ -32,6 +33,9 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-hJJK/RJnSm8QpjGcnxUsemrAsRNYCHSGSH8iUZZYXJI=";
 
+  # npm dependency install fails with nodejs_24: https://github.com/NixOS/nixpkgs/issues/474535
+  nodejs = nodejs_22;
+
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
   };
