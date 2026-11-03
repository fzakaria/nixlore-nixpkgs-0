From: =?utf-8?q?Tristan_Dani=C3=ABl_Maat?= <tm@tlater.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] moonshine: Add all dist contents to the package
Date: Tue, 03 Nov 2026 14:36:45 +0000
Message-ID: <582705.patch.6a79c58b5391@nixpkgs.nixlore.dev>
In-Reply-To: <582705@nixpkgs.nixlore.dev>
References: <582705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582705/commits/6a79c58b5391f7cf26e75206fcc9c6b049760694
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonshine/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
index 2723656465c0..3583151504db 100644
--- a/pkgs/by-name/mo/moonshine/package.nix
+++ b/pkgs/by-name/mo/moonshine/package.nix
@@ -156,6 +156,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # polkit rule for sleep inhibitor
     install -Dm644 dist/50-moonshine-inhibit-sleep.rules \
       "$out/share/polkit-1/rules.d/50-moonshine-inhibit-sleep.rules"
+
+    # systemd service
+    install -d "$out/lib/systemd/system"
+    substitute \
+      dist/moonshine@.service "$out/lib/systemd/system/moonshine@.service" \
+      --replace-fail /usr/bin/start-moonshine.sh "$out/bin/start-moonshine.sh" \
+      --replace-fail 'Group=%i' 'Group=users'
+
+    # startup script used by the systemd service
+    patchShebangs --host dist
+    substitute \
+      dist/start-moonshine.sh "$out/bin/start-moonshine.sh" \
+      --replace-fail /usr/bin/moonshine "$out/bin/moonshine"
+    chmod 755 "$out/bin/start-moonshine.sh"
   '';
 
   postFixup = ''
