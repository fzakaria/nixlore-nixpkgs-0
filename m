From: "Sergei Mishin" <sergei.a.mishin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dasel: fix version check
Date: Wed, 15 Jul 2026 21:03:54 +0000
Message-ID: <542363.patch.d0188b94750e@nixpkgs.nixlore.dev>
In-Reply-To: <542363@nixpkgs.nixlore.dev>
References: <542363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542363/commits/d0188b94750e46b57c20fc80e374a7876c79a1f2
X-GitHub-Login: qezz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dasel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/dasel/package.nix b/pkgs/by-name/da/dasel/package.nix
index 5867793d16b4..ea328179b371 100644
--- a/pkgs/by-name/da/dasel/package.nix
+++ b/pkgs/by-name/da/dasel/package.nix
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
   doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   installCheckPhase = ''
     runHook preInstallCheck
-    if [[ $($out/bin/dasel version) == "v${finalAttrs.version}" ]]; then
+    if [[ $($out/bin/dasel version) == "${finalAttrs.version}" ]]; then
       echo '{ "my": { "favourites": { "colour": "blue" } } }' \
         | $out/bin/dasel -i json 'my.favourites.colour = "red"' \
         | grep "red"
