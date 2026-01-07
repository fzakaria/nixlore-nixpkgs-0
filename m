From: "Kranium Mendoza" <github@kranium.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xzgv: fix build with gcc15
Date: Wed, 07 Jan 2026 09:52:03 +0000
Message-ID: <477683.patch.50e40fa1a4ca@nixpkgs.nixlore.dev>
In-Reply-To: <477683@nixpkgs.nixlore.dev>
References: <477683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477683/commits/50e40fa1a4ca6a2a06b741f276d04cd4a24b5e26
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xz/xzgv/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xz/xzgv/package.nix b/pkgs/by-name/xz/xzgv/package.nix
index 042e5ced098b..4fe8f8cdfa21 100644
--- a/pkgs/by-name/xz/xzgv/package.nix
+++ b/pkgs/by-name/xz/xzgv/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation rec {
     gtk2
     libexif
   ];
+  env.NIX_CFLAGS_COMPILE = toString [
+    # gcc15 build failure
+    "-std=gnu17"
+  ];
   postPatch = ''
     substituteInPlace config.mk \
       --replace /usr/local $out
