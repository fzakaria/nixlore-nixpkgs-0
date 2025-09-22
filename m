From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] radicle-tui: Correct pre/postInstallCheck phase hooks
Date: Mon, 22 Sep 2025 20:44:50 +0000
Message-ID: <445328.patch.d9a643bb9374@nixpkgs.nixlore.dev>
In-Reply-To: <445328@nixpkgs.nixlore.dev>
References: <445328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445328/commits/d9a643bb93743989784077abcd845144d2e13cdc
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-tui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-tui/package.nix b/pkgs/by-name/ra/radicle-tui/package.nix
index 0135691e39dd..8e16edbd5adc 100644
--- a/pkgs/by-name/ra/radicle-tui/package.nix
+++ b/pkgs/by-name/ra/radicle-tui/package.nix
@@ -87,9 +87,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # versionCheckHook doesn't support multiple arguments yet
   doInstallCheck = true;
   installCheckPhase = ''
-    runHook preInstallCheckPhase
+    runHook preInstallCheck
     $out/bin/rad-tui --version --no-forward | grep -F 'rad-tui ${finalAttrs.version}'
-    runHook postInstallCheckPhase
+    runHook postInstallCheck
   '';
 
   passthru.updateScript = ./update.sh;
