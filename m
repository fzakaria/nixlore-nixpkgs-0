From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mandoc: `enableParallelBuilding`
Date: Wed, 10 Jun 2026 22:28:20 +0000
Message-ID: <530530.patch.8cc573cb9f5f@nixpkgs.nixlore.dev>
In-Reply-To: <530530@nixpkgs.nixlore.dev>
References: <530530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530530/commits/8cc573cb9f5fce694b9d80a43bfbf8822ffd41fe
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
index 7d23ca4497fb..04e72acf434c 100644
--- a/pkgs/by-name/ma/mandoc/package.nix
+++ b/pkgs/by-name/ma/mandoc/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
 
   buildInputs = [ zlib ];
 
