From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich-go: skip pre-releases on update script
Date: Thu, 06 Nov 2025 00:35:51 +0000
Message-ID: <458988.patch.310161f7c215@nixpkgs.nixlore.dev>
In-Reply-To: <458988@nixpkgs.nixlore.dev>
References: <458988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458988/commits/310161f7c2159b2a6f62a1269ac0f6fd3cb8936f
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses the `--use-github-releases` which correctly filters out
pre-releases. [1]

[1]: https://github.com/Mic92/nix-update/pull/403
---
 pkgs/by-name/im/immich-go/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/immich-go/package.nix b/pkgs/by-name/im/immich-go/package.nix
index fdfb91acc17c..3bf6a481767a 100644
--- a/pkgs/by-name/im/immich-go/package.nix
+++ b/pkgs/by-name/im/immich-go/package.nix
@@ -55,7 +55,7 @@ buildGoModule rec {
   ];
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
     tests.versionTest = testers.testVersion {
       package = immich-go;
       command = "immich-go --version";
