From: "jys1670" <jys1670@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distrobox: fix bind-mounting by preserving $0
Date: Thu, 12 Feb 2026 15:26:41 +0000
Message-ID: <489819.patch.2f87ef8fdbab@nixpkgs.nixlore.dev>
In-Reply-To: <489819@nixpkgs.nixlore.dev>
References: <489819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489819/commits/2f87ef8fdbabc6df0fbaf59ad14598864711ed4c
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distrobox/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/distrobox/package.nix b/pkgs/by-name/di/distrobox/package.nix
index 92864244106a..96c09f66cda0 100644
--- a/pkgs/by-name/di/distrobox/package.nix
+++ b/pkgs/by-name/di/distrobox/package.nix
@@ -43,8 +43,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     wrapProgram "$out/bin/distrobox-generate-entry" \
       --prefix PATH ":" ${lib.makeBinPath [ wget ]}
 
-    wrapProgram "$out/bin/${finalAttrs.meta.mainProgram}" \
-      --prefix PATH ":" ${lib.makeBinPath [ gnugrep ]}
+    mv "$out/bin/${finalAttrs.meta.mainProgram}" "$out/bin/.${finalAttrs.meta.mainProgram}-wrapped"
+    makeWrapper "${stdenvNoCC.shell}" "$out/bin/${finalAttrs.meta.mainProgram}" \
+      --prefix PATH ":" "${lib.makeBinPath [ gnugrep ]}" \
+      --add-flags "-c 'source \"$out/bin/.${finalAttrs.meta.mainProgram}-wrapped\"' \"\$0\""
 
     mkdir -p $out/share/distrobox
     echo 'container_additional_volumes="/nix:/nix"' > $out/share/distrobox/distrobox.conf
