From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/33] qubes-gui-daemon: nixfmt
Date: Wed, 11 Sep 2024 15:55:59 +0000
Message-ID: <341215.patch.bd8d1ba3a5cf@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/bd8d1ba3a5cfdc1cc7b6bd18f2d821206ddc2401
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qubes-gui-daemon/package.nix | 38 +++++++++++---------
 1 file changed, 22 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/qu/qubes-gui-daemon/package.nix b/pkgs/by-name/qu/qubes-gui-daemon/package.nix
index eadf5054e903..07a3c7b85a34 100644
--- a/pkgs/by-name/qu/qubes-gui-daemon/package.nix
+++ b/pkgs/by-name/qu/qubes-gui-daemon/package.nix
@@ -61,7 +61,7 @@ let
       pulseaudio
     ];
 
-    buildFlags = ["all"];
+    buildFlags = [ "all" ];
 
     postInstall = ''
       mv $out/usr/* $out/
@@ -76,25 +76,28 @@ let
     '';
 
     # Package setups fortification by itself, nixos flags cause "_FORTIFY_SOURCE redefined" error
-    hardeningDisable = ["fortify"];
+    hardeningDisable = [ "fortify" ];
 
     makeFlags = [ "DESTDIR=$(out)" ];
   };
   # TODO: Patch xwayland derivation instead, and pass wrapper flags here?
-  xwayland-patched = runCommand "xwayland-qubes" {
-    nativeBuildInputs = [
-      makeWrapper
-    ];
-  } ''
-    mkdir -p $out
-    cp -r ${xwayland}/* $out/
-    chmod -R a+w $out/bin
+  xwayland-patched =
+    runCommand "xwayland-qubes"
+      {
+        nativeBuildInputs = [
+          makeWrapper
+        ];
+      }
+      ''
+        mkdir -p $out
+        cp -r ${xwayland}/* $out/
+        chmod -R a+w $out/bin
 
-    wrapProgram $out/bin/Xwayland \
-      --prefix LD_PRELOAD : ${daemon}/lib/qubes-gui-daemon/shmoverride.so
-    substituteInPlace $out/share/applications/org.freedesktop.Xwayland.desktop \
-      --replace-fail "Exec=${xwayland}/bin/Xwayland" "Exec=$out/bin/Xwayland"
-  '';
+        wrapProgram $out/bin/Xwayland \
+          --prefix LD_PRELOAD : ${daemon}/lib/qubes-gui-daemon/shmoverride.so
+        substituteInPlace $out/share/applications/org.freedesktop.Xwayland.desktop \
+          --replace-fail "Exec=${xwayland}/bin/Xwayland" "Exec=$out/bin/Xwayland"
+      '';
 in
 daemon.overrideAttrs {
   passthru = {
@@ -105,7 +108,10 @@ daemon.overrideAttrs {
     description = "Qubes GUID and Xorg LD_PRELOAD payload";
     homepage = "https://qubes-os.org";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ lach sigmasquadron ];
+    maintainers = with lib.maintainers; [
+      lach
+      sigmasquadron
+    ];
     platforms = lib.platforms.linux;
   };
 }
