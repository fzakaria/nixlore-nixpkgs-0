From: "Jonas Pflanzer" <noreply@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elephant: fix build by handling empty runtimeDeps
Date: Sun, 08 Nov 2026 18:18:15 +0000
Message-ID: <585033.patch.15a51d19ad27@nixpkgs.nixlore.dev>
In-Reply-To: <585033@nixpkgs.nixlore.dev>
References: <585033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585033/commits/15a51d19ad27fe2692e503b80bb719a083a69feb
X-GitHub-Login: emankced
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elephant/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/elephant/package.nix b/pkgs/by-name/el/elephant/package.nix
index 509e274d3c83..b190b393cc96 100644
--- a/pkgs/by-name/el/elephant/package.nix
+++ b/pkgs/by-name/el/elephant/package.nix
@@ -78,7 +78,7 @@ buildGoModule (finalAttrs: {
 
   postInstall = ''
     wrapProgram $out/bin/elephant \
-      --prefix PATH : ${lib.makeBinPath runtimeDeps} \
+      --prefix PATH : "${lib.makeBinPath runtimeDeps}" \
       --set ELEPHANT_PROVIDER_DIR "$out/lib/elephant/providers"
   '';
 
