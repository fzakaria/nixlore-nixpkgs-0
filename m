From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcpc: move icon to spec-compliant location
Date: Fri, 27 Feb 2026 23:16:19 +0000
Message-ID: <495023.patch.70800c2e5c3f@nixpkgs.nixlore.dev>
In-Reply-To: <495023@nixpkgs.nixlore.dev>
References: <495023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495023/commits/70800c2e5c3f4b683987443ee1005cf53df9b189
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcpc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xc/xcpc/package.nix b/pkgs/by-name/xc/xcpc/package.nix
index e15c4f1e540a..67293854b9e1 100644
--- a/pkgs/by-name/xc/xcpc/package.nix
+++ b/pkgs/by-name/xc/xcpc/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   postInstall = ''
+    install -D $out/share/pixmaps/xcpc.png -t $out/share/icons/hicolor/64x64/apps
+    rm -r $out/share/pixmaps
     substituteInPlace $out/share/applications/xcpc.desktop --replace-fail \
       "$out/bin/" ""
     substituteInPlace $out/share/applications/xcpc.desktop --replace-fail \
