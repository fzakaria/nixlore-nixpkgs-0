From: "Al McElrath" <hello@yrns.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sse2neon: disable fortify
Date: Wed, 04 Feb 2026 19:13:25 +0000
Message-ID: <487020.patch.e87ed64241ec@nixpkgs.nixlore.dev>
In-Reply-To: <487020@nixpkgs.nixlore.dev>
References: <487020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487020/commits/e87ed64241ec6cf79caa76cdd424f688549a34a3
X-GitHub-Login: yrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sse2neon/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ss/sse2neon/package.nix b/pkgs/by-name/ss/sse2neon/package.nix
index 7b4420e62f82..b8fbb15c155a 100644
--- a/pkgs/by-name/ss/sse2neon/package.nix
+++ b/pkgs/by-name/ss/sse2neon/package.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vb9k+KjiGodVngza0R18LjfPTlsqFbzqXZqefm6KHj0=";
   };
 
+  hardeningDisable = [ "fortify" ];
+
   doCheck = true;
 
   installPhase = ''
