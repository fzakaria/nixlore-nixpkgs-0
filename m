From: "Tsuyumi25" <anokanatamede@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetrio-desktop: fix StartupWMClass for Wayland dock icon matching
Date: Fri, 01 May 2026 06:34:38 +0000
Message-ID: <515316.patch.150e0a850a06@nixpkgs.nixlore.dev>
In-Reply-To: <515316@nixpkgs.nixlore.dev>
References: <515316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515316/commits/150e0a850a067872ccbf2d699b4511a2b9185d57
X-GitHub-Login: Tsuyumi25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetrio-desktop/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tetrio-desktop/package.nix b/pkgs/by-name/te/tetrio-desktop/package.nix
index a7ba025f0029..2e29cae9eeb1 100644
--- a/pkgs/by-name/te/tetrio-desktop/package.nix
+++ b/pkgs/by-name/te/tetrio-desktop/package.nix
@@ -75,7 +75,8 @@ stdenv.mkDerivation {
         cp ${asarPath} $out/share/TETR.IO/app.asar
 
         substituteInPlace $out/share/applications/TETR.IO.desktop \
-          --replace-fail "Exec=/opt/TETR.IO/TETR.IO" "Exec=$out/bin/tetrio"
+          --replace-fail "Exec=/opt/TETR.IO/TETR.IO" "Exec=$out/bin/tetrio" \
+          --replace-fail "StartupWMClass=TETR.IO" "StartupWMClass=tetrio-desktop"
 
         runHook postInstall
       '';
