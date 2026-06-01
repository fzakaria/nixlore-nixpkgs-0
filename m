From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eigen_5: fix Fontconfig error
Date: Mon, 01 Jun 2026 16:55:22 +0000
Message-ID: <526787.patch.6ebea2cd59a2@nixpkgs.nixlore.dev>
In-Reply-To: <526787@nixpkgs.nixlore.dev>
References: <526787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526787/commits/6ebea2cd59a2f1bf43e8322a2d5ba190f94ffd11
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigen_5/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ei/eigen_5/package.nix b/pkgs/by-name/ei/eigen_5/package.nix
index 9e03b7c319d4..83c2928b6eb6 100644
--- a/pkgs/by-name/ei/eigen_5/package.nix
+++ b/pkgs/by-name/ei/eigen_5/package.nix
@@ -52,6 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = lib.optionalString withDoc ''
+    # Fontconfig error: No writable cache directories
+    export XDG_CACHE_HOME="$(mktemp -d)"
+
     cmake --build . -t install-doc
   '';
 
