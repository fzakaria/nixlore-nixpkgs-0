From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/44] opencode: expose `theme.json` over `passthru.jsonschema`
Date: Sat, 07 Nov 2026 05:36:45 +0000
Message-ID: <584289.patch.11b10e4d2f63@nixpkgs.nixlore.dev>
In-Reply-To: <584289@nixpkgs.nixlore.dev>
References: <584289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584289/commits/11b10e4d2f6357c6901312f30e57bc3902831254
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 52c32542f0a023806ca5c1d3dcc482925bb2dd79)
---
 pkgs/by-name/op/opencode/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 9bd4cb1df1ac..f709a903f832 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -155,6 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -Dm644 config.json $out/share/opencode/config.json
     install -Dm644 tui.json $out/share/opencode/tui.json
+    install -Dm644 ../web/public/theme.json $out/share/opencode/theme.json
 
     runHook postInstall
   '';
@@ -185,6 +186,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     jsonschema = {
       config = "${finalAttrs.finalPackage}/share/opencode/config.json";
+      theme = "${finalAttrs.finalPackage}/share/opencode/theme.json";
       tui = "${finalAttrs.finalPackage}/share/opencode/tui.json";
     };
     updateScript = nix-update-script {
