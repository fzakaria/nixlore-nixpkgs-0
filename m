From: "dfdgsdfg" <dfdgsdfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kime: fetch Qt5 fix from merged upstream commit
Date: Fri, 25 Sep 2026 14:02:44 +0000
Message-ID: <566861.patch.a83d8ea2dfc0@nixpkgs.nixlore.dev>
In-Reply-To: <566861@nixpkgs.nixlore.dev>
References: <566861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566861/commits/a83d8ea2dfc021327a0fae05aa85c68592d2f389
X-GitHub-Login: dfdgsdfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the upstream squash-merged commit for a durable patch URL. Exclude the changelog so the normalized patch and its hash remain identical to the previously tested Qt5 fix.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ki/kime/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kime/package.nix b/pkgs/by-name/ki/kime/package.nix
index 4ed345bd6e34..ca1cf7d2c3fb 100644
--- a/pkgs/by-name/ki/kime/package.nix
+++ b/pkgs/by-name/ki/kime/package.nix
@@ -53,7 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Qt5 input context discovery fix from upstream #785, merged after the 3.2.0 release.
     (fetchpatch {
-      url = "https://github.com/Riey/kime/commit/bf443176f2eb49899daf819618c0be322cba3d55.patch";
+      url = "https://github.com/Riey/kime/commit/8369b5faf78a49f3c1d0d0da0f43b5777fbda17d.patch";
+      excludes = [ "docs/CHANGELOG.md" ];
       hash = "sha256-PTomeZnWegDtbyZGVxGHtdK+jp9fB7zp1Du9EdOsHuM=";
     })
   ];
