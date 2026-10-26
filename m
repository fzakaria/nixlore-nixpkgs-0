From: "Berk D. Demir" <bdd@mindcast.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password-gui: Switch to autoPatchelfHook
Date: Mon, 26 Oct 2026 00:02:45 +0000
Message-ID: <579025.patch.ce4e383d1929@nixpkgs.nixlore.dev>
In-Reply-To: <579025@nixpkgs.nixlore.dev>
References: <579025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579025/commits/ce4e383d1929094aba0723ba127e1ada5e885ac5
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More resilient interp and rpath patching with a hook that's popular
enough:

```
  % rg --type nix --iglob '!test/' -l autoPatchelfHook | wc -l
  616
```

When the upstream adds new binaries, ideally we won't need to get into
linux.nix to name them.

With `autoPatchelfHook` we also keep the rpath entries limited to only
required libraries plus $out/1password/share and libGL's path.

Fixes 8.12.42 breakage reported by @iniw in #576689, by fixing
`chrome_crashpad_handler`'s interp and rpath.

Also fixes `chrome-sandbox` binary that wasn't getting patchelf
attention. Though I doubt this broke anything for NixOS users. I found
out this is used only when unprivileged user namespaces aren't
available. One has to either pass a kernel cmdline for this or set
sysctl user.max_user_namespaces to 0.
---
 pkgs/by-name/_1/_1password-gui/linux.nix | 147 ++++++++++++-----------
 1 file changed, 77 insertions(+), 70 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
index bd210a83a126..6b6a8d777480 100644
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -5,8 +5,13 @@
   version,
   src,
   meta,
+
+  # nativeBuildInputs
+  autoPatchelfHook,
   makeShellWrapper,
   wrapGAppsHook3,
+
+  # buildInputs
   alsa-lib,
   at-spi2-atk,
   at-spi2-core,
@@ -29,12 +34,14 @@
   libxkbcommon,
   libxshmfence,
   libGL,
-  libappindicator,
   libgbm,
   nspr,
   nss,
   pango,
   systemd,
+
+  # runtime dependencies
+  libappindicator,
   udev,
   xdg-utils,
 
@@ -57,84 +64,84 @@ stdenv.mkDerivation {
     ;
 
   nativeBuildInputs = [
+    autoPatchelfHook
     makeShellWrapper
     wrapGAppsHook3
   ];
-  buildInputs = [ glib ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    gdk-pixbuf
+    glib
+    gtk3
+    libx11
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxrandr
+    libdrm
+    libxcb
+    libxkbcommon
+    libxshmfence
+    libgbm
+    nspr
+    nss
+    pango
+    systemd
+    (lib.getLib stdenv.cc.cc)
+  ];
+
+  # Electron loads this with dlopen(), so it never appears in DT_NEEDED.
+  runtimeDependencies = [ libappindicator ];
+
+  # Applied to every patched file, including bundled libraries (¯\_(ツ)_/¯)
+  # ANGLE's libGLESv2.so dlopen()s libEGL.so.1 itself, and Electron dlopen()s
+  # libraries bundled next to its executable.
+  appendRunpaths = [
+    "${lib.getLib libGL}/lib"
+    "${placeholder "out"}/share/1password"
+  ];
 
   dontConfigure = true;
   dontBuild = true;
+  # Keep patchELF's --shrink-rpath from removing the dlopen()-only entries above.
   dontPatchELF = true;
   dontWrapGApps = true;
 
-  installPhase =
-    let
-      rpath =
-        lib.makeLibraryPath [
-          alsa-lib
-          at-spi2-atk
-          at-spi2-core
-          atk
-          cairo
-          cups
-          dbus
-          expat
-          gdk-pixbuf
-          glib
-          gtk3
-          libx11
-          libxcomposite
-          libxdamage
-          libxext
-          libxfixes
-          libxrandr
-          libdrm
-          libxcb
-          libxkbcommon
-          libxshmfence
-          libGL
-          libappindicator
-          libgbm
-          nspr
-          nss
-          pango
-          systemd
-        ]
-        + ":${lib.getLib stdenv.cc.cc}/lib64";
-    in
-    ''
-      runHook preInstall
-
-      mkdir -p $out/bin $out/share/1password
-      cp -a * $out/share/1password
-
-      # Desktop file
-      install -Dt $out/share/applications resources/*.desktop
-      substituteInPlace $out/share/applications/*.desktop \
-        --replace-fail 'Exec=/opt/1Password/1password' 'Exec=1password'
-
-    ''
-    + (lib.optionalString (polkitPolicyOwners != [ ]) ''
-      # Polkit file
-        mkdir -p $out/share/polkit-1/actions
-        substitute com.1password.1Password.policy.tpl $out/share/polkit-1/actions/com.1password.1Password.policy --replace-fail "\''${POLICY_OWNERS}" "${policyOwners}"
-    '')
-    + ''
-
-      # Icons
-      cp -a resources/icons $out/share
-
-      interp="$(cat $NIX_CC/nix-support/dynamic-linker)"
-      patchelf --set-interpreter $interp $out/share/1password/{1password,1Password-BrowserSupport,1Password-LastPass-Exporter,op-ssh-sign}
-      patchelf --set-rpath ${rpath}:$out/share/1password $out/share/1password/{1password,1Password-BrowserSupport,1Password-LastPass-Exporter,op-ssh-sign}
-      for file in $(find $out -type f -name \*.so\* ); do
-        patchelf --set-rpath ${rpath}:$out/share/1password $file
-      done
-
-      ln -s $out/share/1password/op-ssh-sign $out/bin/op-ssh-sign
-
-      runHook postInstall
-    '';
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/1password
+    cp -a * $out/share/1password
+
+    # Desktop file
+    install -Dt $out/share/applications resources/*.desktop
+    substituteInPlace $out/share/applications/*.desktop \
+      --replace-fail 'Exec=/opt/1Password/1password' 'Exec=1password'
+
+  ''
+  + (lib.optionalString (polkitPolicyOwners != [ ]) ''
+    # Polkit file
+      mkdir -p $out/share/polkit-1/actions
+      substitute com.1password.1Password.policy.tpl $out/share/polkit-1/actions/com.1password.1Password.policy --replace-fail "\''${POLICY_OWNERS}" "${policyOwners}"
+  '')
+  + ''
+
+    # Icons
+    cp -a resources/icons $out/share
+
+    ln -s $out/share/1password/op-ssh-sign $out/bin/op-ssh-sign
+
+    runHook postInstall
+  '';
 
   preFixup = ''
     # makeWrapper defaults to makeBinaryWrapper due to wrapGAppsHook
