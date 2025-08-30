From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anydesk: add systemd service
Date: Sat, 30 Aug 2025 06:02:44 +0000
Message-ID: <438522.patch.b32ce9753cd9@nixpkgs.nixlore.dev>
In-Reply-To: <438522@nixpkgs.nixlore.dev>
References: <438522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438522/commits/b32ce9753cd98e2099a6c23a0d805269dedd0399
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anydesk/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index 274f726d5ba6..e56e833a6085 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -98,13 +98,18 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace systemd/anydesk.service --replace-fail "/usr/bin/anydesk" "$out/bin/anydesk"
+  '';
+
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin $out/share/{applications,doc/anydesk,icons/hicolor}
+    mkdir -p $out/bin $out/share/{applications,doc/anydesk,icons/hicolor} $out/lib/systemd/system
     install -m755 anydesk $out/bin/anydesk
     cp copyright README $out/share/doc/anydesk
     cp -r icons/hicolor/* $out/share/icons/hicolor/
+    cp systemd/anydesk.service $out/lib/systemd/system/anydesk.service
 
     runHook postInstall
   '';
