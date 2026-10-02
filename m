From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] autenticacao-gov-pt-bin: add changelog, mainProgram and sourceProvenance
Date: Fri, 02 Oct 2026 22:50:03 +0000
Message-ID: <569608.patch.e3caf4427ac3@nixpkgs.nixlore.dev>
In-Reply-To: <569608@nixpkgs.nixlore.dev>
References: <569608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569608/commits/e3caf4427ac345f74800b95ec3514e3d17feb3e6
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
index fc722457a8da..527bc9cd43b6 100644
--- a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
+++ b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
   desktopItems = [
     (makeDesktopItem {
       name = finalAttrs.pname;
-      exec = finalAttrs.pname;
+      exec = finalAttrs.meta.mainProgram;
       desktopName = "Autenticação.gov";
       genericName = "Portuguese eID Data";
       comment = "Middleware for Electronic Identification in Portugal";
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall = ''
-    makeWrapper "${proot}/bin/proot" "$out/bin/${finalAttrs.pname}" \
+    makeWrapper "${proot}/bin/proot" "$out/bin/${finalAttrs.meta.mainProgram}" \
       --add-flags "-b" \
       --add-flags "$out/app:/app" \
       --add-flags "$out/app/bin/eidguiV2" \
@@ -139,6 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    changelog = "https://github.com/amagovpt/autenticacao.gov/releases/tag/v${finalAttrs.version}";
     description = "Middleware for Electronic Identification in Portugal (with precompiled binaries by AMA)";
     homepage = "https://www.autenticacao.gov.pt/";
     license = lib.licenses.eupl12;
@@ -164,6 +165,8 @@ stdenv.mkDerivation (finalAttrs: {
       official binary avoids this limitation and provides full functionality.
     '';
     maintainers = with lib.maintainers; [ vaavaav ];
+    mainProgram = "autenticacao-gov-pt-bin";
     platforms = lib.platforms.linux;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 })
