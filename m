From: "electria" <elec3137+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hw-probe: fix broken wrapper args
Date: Sat, 05 Dec 2026 05:22:00 +0000
Message-ID: <597805.patch.915bec7b2ada@nixpkgs.nixlore.dev>
In-Reply-To: <597805@nixpkgs.nixlore.dev>
References: <597805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597805/commits/915bec7b2ada83f0a1e8cc1c370de71201e16ee3
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hw-probe/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hw/hw-probe/package.nix b/pkgs/by-name/hw/hw-probe/package.nix
index d9521ba04fde..e45aa63f86d1 100644
--- a/pkgs/by-name/hw/hw-probe/package.nix
+++ b/pkgs/by-name/hw/hw-probe/package.nix
@@ -119,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
         ++ lib.optionals withRecommended recommendedPrograms
         ++ lib.optionals withSuggested suggestedPrograms;
     in
-    [
+    lib.concatStringsSep " " [
       "--set"
       "PERL5LIB"
       "${perlPackages.makePerlPath (
