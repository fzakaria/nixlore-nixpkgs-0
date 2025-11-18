From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] distrobox: ensure grep is in the PATH
Date: Tue, 18 Nov 2025 22:00:07 +0000
Message-ID: <463010.patch.7a5334bc3e83@nixpkgs.nixlore.dev>
In-Reply-To: <463010@nixpkgs.nixlore.dev>
References: <463010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463010/commits/7a5334bc3e835c9884c97729602cbfb1b049644e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distrobox/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/di/distrobox/package.nix b/pkgs/by-name/di/distrobox/package.nix
index 8946a7355b9c..e92fb1692d51 100644
--- a/pkgs/by-name/di/distrobox/package.nix
+++ b/pkgs/by-name/di/distrobox/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   wget,
+  gnugrep,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -40,6 +41,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     wrapProgram "$out/bin/distrobox-generate-entry" \
       --prefix PATH ":" ${lib.makeBinPath [ wget ]}
 
+    wrapProgram "$out/bin/${finalAttrs.meta.mainProgram}" \
+      --prefix PATH ":" ${lib.makeBinPath [ gnugrep ]}
+
     mkdir -p $out/share/distrobox
     echo 'container_additional_volumes="/nix:/nix"' > $out/share/distrobox/distrobox.conf
   '';
@@ -55,5 +59,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = licenses.gpl3Only;
     platforms = platforms.linux;
     maintainers = with maintainers; [ atila ];
+    mainProgram = "distrobox";
   };
 })
