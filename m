From: "Sam Pickering" <83871143+samhpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] fastmail-desktop: fix URL scheme handling on Linux
Date: Thu, 26 Mar 2026 13:38:20 +0000
Message-ID: <503745.patch.dd09e1f15c94@nixpkgs.nixlore.dev>
In-Reply-To: <503745@nixpkgs.nixlore.dev>
References: <503745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503745/commits/dd09e1f15c9425953cf823573f56234d3bdd425b
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Fastmail desktop app is registered as a scheme handler for
fastmail://. The %U in the original Exec command is necessary to pass
handled URLs to the app.

(cherry picked from commit 31ea9f4ab201af34fb4063d3bf5fab32c68dd16a)
---
 pkgs/by-name/fa/fastmail-desktop/linux.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fastmail-desktop/linux.nix b/pkgs/by-name/fa/fastmail-desktop/linux.nix
index 63d8fbeb2ef9..d421c288f261 100644
--- a/pkgs/by-name/fa/fastmail-desktop/linux.nix
+++ b/pkgs/by-name/fa/fastmail-desktop/linux.nix
@@ -57,7 +57,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     install -D "${appimageContents}/production.desktop" "$out/share/applications/fastmail.desktop"
     substituteInPlace "$out/share/applications/fastmail.desktop" \
-      --replace-fail "Exec=AppRun --no-sandbox %U" "Exec=fastmail" \
+      --replace-fail "Exec=AppRun --no-sandbox %U" "Exec=fastmail %U" \
       --replace-fail "Icon=production" "Icon=fastmail" \
 
     for res in 16 24 32 48 64 128 256 512 1024; do
