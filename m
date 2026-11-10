From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] barracuda: fix build with GCC 16
Date: Tue, 10 Nov 2026 08:21:53 +0000
Message-ID: <585993.patch.e8cf32fabb25@nixpkgs.nixlore.dev>
In-Reply-To: <585993@nixpkgs.nixlore.dev>
References: <585993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585993/commits/e8cf32fabb2597d4b3f5847fcbd77db981b22660
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/barracuda/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ba/barracuda/package.nix b/pkgs/by-name/ba/barracuda/package.nix
index c3b9d2171bb3..aeb3a68b23d7 100644
--- a/pkgs/by-name/ba/barracuda/package.nix
+++ b/pkgs/by-name/ba/barracuda/package.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable";
+
   enableParallelBuilding = true;
 
   installPhase = ''
