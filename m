From: "DashieTM" <fabio.lenherr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siege: use gnu17 for build
Date: Sat, 16 May 2026 15:23:09 +0000
Message-ID: <520974.patch.3fb76936d9b0@nixpkgs.nixlore.dev>
In-Reply-To: <520974@nixpkgs.nixlore.dev>
References: <520974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520974/commits/3fb76936d9b033eaf8c451d113984dfa29ed4dc3
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siege/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/si/siege/package.nix b/pkgs/by-name/si/siege/package.nix
index d7bc095f546e..647c4dcd3594 100644
--- a/pkgs/by-name/si/siege/package.nix
+++ b/pkgs/by-name/si/siege/package.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   env =
     lib.optionalAttrs stdenv.hostPlatform.isLinux {
       NIX_LDFLAGS = toString [ "-lgcc_s" ];
+      NIX_CFLAGS_COMPILE = "-std=gnu17";
     }
     // lib.optionalAttrs stdenv.cc.isClang {
       # Borrowed solution from homebrew: https://github.com/Homebrew/homebrew-core/blob/1c7c95183c0984a84b1680422afab6578c300a27/Formula/s/siege.rb#L31
