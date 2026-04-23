From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papers: add macOS app bundle
Date: Thu, 23 Apr 2026 14:51:31 +0000
Message-ID: <512801.patch.bc2e15c4dcfa@nixpkgs.nixlore.dev>
In-Reply-To: <512801@nixpkgs.nixlore.dev>
References: <512801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512801/commits/bc2e15c4dcfaadab162a64809af5c593461e900d
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papers/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
index 77570ce478a1..7982fa11f1e9 100644
--- a/pkgs/by-name/pa/papers/package.nix
+++ b/pkgs/by-name/pa/papers/package.nix
@@ -122,6 +122,20 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     substituteInPlace $out/share/thumbnailers/papers.thumbnailer \
       --replace-fail '=papers-thumbnailer' "=$out/bin/papers-thumbnailer"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    appDir="$out/Applications/Papers.app/Contents"
+
+    mkdir -p "$appDir"/{MacOS,Resources}
+
+    install -Dm444 "../build-aux/macos/Info.plist" "$appDir/Info.plist"
+    install -Dm444 "../build-aux/macos/Papers.icns" "$appDir/Resources/Papers.icns"
+
+    substituteInPlace "$appDir/Info.plist" \
+      --replace-fail "<string>1.0</string>" "<string>${finalAttrs.version}</string>" \
+      --replace-fail "<string>1</string>" "<string>${finalAttrs.version}</string>"
+
+    ln -s "$out/bin/papers" "$appDir/MacOS/Papers"
   '';
 
   preFixup = ''
