From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-continuwuity: only enable liburing on linux
Date: Sun, 08 Nov 2026 20:00:04 +0000
Message-ID: <585079.patch.8b8749c18f66@nixpkgs.nixlore.dev>
In-Reply-To: <585079@nixpkgs.nixlore.dev>
References: <585079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585079/commits/8b8749c18f667b2eda159bb7cc744ec1056a5cd9
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-continuwuity/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
index b2ec3951090f..99d22eaf552b 100644
--- a/pkgs/by-name/ma/matrix-continuwuity/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity/package.nix
@@ -38,6 +38,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     bzip2
     zstd
     rust-jemalloc-sys-unprefixed
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     liburing
   ];
 
