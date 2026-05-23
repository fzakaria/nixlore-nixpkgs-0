From: "Ian Kerins" <git@isk.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amp-cli: fix build on darwin
Date: Sat, 23 May 2026 20:33:19 +0000
Message-ID: <523458.patch.541202d7c6ec@nixpkgs.nixlore.dev>
In-Reply-To: <523458@nixpkgs.nixlore.dev>
References: <523458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523458/commits/541202d7c6ec1f2064f57cf0bb812feedcf90539
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version check fails because it is executed before `postPhases` and
`postPatchelf`, therefore the binary is yet to be resigned.

`postInstall` runs before the version check, so fixes this problem.
---
 pkgs/by-name/am/amp-cli/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index 1132acdd5c01..dce2c2c07794 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -56,8 +56,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postPhases = lib.optionals stdenvNoCC.hostPlatform.isDarwin [ "postPatchelf" ];
-  postPatchelf = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
+  postInstall = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
     '${lib.getExe' cctools "${cctools.targetPrefix}install_name_tool"}' $out/libexec/amp-cli/amp \
       -change /usr/lib/libicucore.A.dylib '${lib.getLib darwin.ICU}/lib/libicucore.A.dylib'
     '${lib.getExe rcodesign}' sign --code-signature-flags linker-signed $out/libexec/amp-cli/amp
