From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriametrics: enable cgo to fix zstd decompression crash
Date: Sat, 03 Oct 2026 07:26:02 +0000
Message-ID: <569691.patch.26550a1e425a@nixpkgs.nixlore.dev>
In-Reply-To: <569691@nixpkgs.nixlore.dev>
References: <569691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569691/commits/26550a1e425acc1709550a279402bccea55c69fb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f71476e8faba8240824d77877d2da77cc42e6d00)
---
 pkgs/by-name/vi/victoriametrics/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
index 4bbb48639808..c57e0e2cc8ac 100644
--- a/pkgs/by-name/vi/victoriametrics/package.nix
+++ b/pkgs/by-name/vi/victoriametrics/package.nix
@@ -24,7 +24,8 @@ buildGo127Module (finalAttrs: {
   };
 
   vendorHash = null;
-  env.CGO_ENABLED = 0;
+  # cgo enabled to work around https://github.com/VictoriaMetrics/VictoriaMetrics/issues/11683
+  env.CGO_ENABLED = 1;
 
   subPackages =
     lib.optionals withServer [
