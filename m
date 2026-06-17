From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchFromSourcehut: expose tag in derivation attrs
Date: Wed, 17 Jun 2026 05:42:13 +0000
Message-ID: <532537.patch.7db3d8617a49@nixpkgs.nixlore.dev>
In-Reply-To: <532537@nixpkgs.nixlore.dev>
References: <532537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532537/commits/7db3d8617a49f81f61b452bfd248aa198a1e20e7
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other fetchers (fetchFromGitHub, fetchFromGitLab, etc.) expose tag such
that the attribute src.tag can be accessed. Add this to
fetchFromSourcehut as well.

I need this for a script I'm working on.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/build-support/fetchsourcehut/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchsourcehut/default.nix b/pkgs/build-support/fetchsourcehut/default.nix
index 2433238aa698..3291cfc9bef6 100644
--- a/pkgs/build-support/fetchsourcehut/default.nix
+++ b/pkgs/build-support/fetchsourcehut/default.nix
@@ -90,6 +90,7 @@ makeOverridable (
   in
   cases.${fetcher}.fetch cases.${fetcher}.arguments
   // {
+    inherit tag;
     rev = rev';
     meta.homepage = "${baseUrl}";
   }
