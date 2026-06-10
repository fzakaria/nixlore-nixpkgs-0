From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mandoc: `strictDeps`, `__structuredAttrs`
Date: Wed, 10 Jun 2026 22:28:19 +0000
Message-ID: <530530.patch.477327d665db@nixpkgs.nixlore.dev>
In-Reply-To: <530530@nixpkgs.nixlore.dev>
References: <530530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530530/commits/477327d665dbd47ccd55a7199ba6b5eeb2a234b5
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix store make-content-addressed` gives the same output
before and after this change
---
 pkgs/by-name/ma/mandoc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/mandoc/package.nix b/pkgs/by-name/ma/mandoc/package.nix
index 22d603e8ef20..7d23ca4497fb 100644
--- a/pkgs/by-name/ma/mandoc/package.nix
+++ b/pkgs/by-name/ma/mandoc/package.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "8bf0d570f01e70a6e124884088870cbed7537f36328d512909eb10cd53179d9c";
   };
 
+  __structuredAttrs = true;
+
   buildInputs = [ zlib ];
 
   configureLocal = ''
