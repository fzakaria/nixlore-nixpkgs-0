From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jackass: cleanup, add nix-update-script
Date: Thu, 23 Oct 2025 13:23:40 +0000
Message-ID: <454895.patch.ac504840a5a5@nixpkgs.nixlore.dev>
In-Reply-To: <454895@nixpkgs.nixlore.dev>
References: <454895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454895/commits/ac504840a5a53bf3ce2f76512d2e5f750db67572
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jackass/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jackass/package.nix b/pkgs/by-name/ja/jackass/package.nix
index de9a4bcaecb7..3b40480a491d 100644
--- a/pkgs/by-name/ja/jackass/package.nix
+++ b/pkgs/by-name/ja/jackass/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   vst2-sdk,
   wine64,
+  nix-update-script,
   enableJackAssWine64 ? false,
 }:
 
@@ -41,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  enableParallelBuilding = true;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "VST plugin that provides JACK-MIDI support for VST hosts";
@@ -51,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       applications. Set enableJackAssWine64 to true to enable this output.
     '';
     homepage = "https://github.com/falkTX/JackAss";
-    maintainers = with lib.maintainers; [ PowerUser64 ];
+    maintainers = with lib.maintainers; [PowerUser64 ];
     license = [ lib.licenses.mit ];
     platforms = lib.platforms.linux;
   };
