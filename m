From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pihole-ftl: remove superfluous installPhase
Date: Fri, 02 Oct 2026 14:17:46 +0000
Message-ID: <569464.patch.8ee7cd00ea5f@nixpkgs.nixlore.dev>
In-Reply-To: <569464@nixpkgs.nixlore.dev>
References: <569464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569464/commits/8ee7cd00ea5f4a71e5a6aabb685ef1971b13023d
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pihole-ftl/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
index 7fe5bb685ab7..60b5f8972410 100644
--- a/pkgs/by-name/pi/pihole-ftl/package.nix
+++ b/pkgs/by-name/pi/pihole-ftl/package.nix
@@ -67,14 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "execv" "execvp"
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D pihole-FTL $out/bin/${finalAttrs.meta.mainProgram}
-
-    runHook postInstall
-  '';
-
   passthru = {
     settingsTemplate = ./pihole.toml;
     tests = nixosTests.pihole-ftl;
