From: "Swaggeroo" <swaggerooo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deej: init at 0.9.10
Date: Fri, 17 Apr 2026 21:28:02 +0000
Message-ID: <511013.patch.e19c192b142b@nixpkgs.nixlore.dev>
In-Reply-To: <511013@nixpkgs.nixlore.dev>
References: <511013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511013/commits/e19c192b142b5e541450f5ff41dcc754262b802c
X-GitHub-Login: Swaggeroo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deej/package.nix | 60 ++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/de/deej/package.nix

diff --git a/pkgs/by-name/de/deej/package.nix b/pkgs/by-name/de/deej/package.nix
new file mode 100644
index 000000000000..ba3080dfa39c
--- /dev/null
+++ b/pkgs/by-name/de/deej/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  gtk3,
+  libappindicator-gtk3,
+  webkitgtk_4_1,
+}:
+
+buildGoModule {
+  pname = "deej";
+  version = "0.9.10";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "omriharel";
+    repo = "deej";
+    rev = "v0.9.10";
+    hash = "sha256-T6S3FQ9vxl4R3D+uiJ83z1ueK+3pfASEjpRI+HjIV0M=";
+  };
+
+  vendorHash = "sha256-1gjFPD7YV2MTp+kyC+hsj+NThmYG3hlt6AlOzXmEKyA=";
+
+  subPackages = [ "cmd" ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    gtk3
+    libappindicator-gtk3
+    webkitgtk_4_1
+  ];
+
+  preBuild = ''
+    # getlantern/systray hardcodes webkit2gtk-4.0
+    for file in $(grep -rl "webkit2gtk-4.0" .); do
+      substituteInPlace "$file" --replace-fail "webkit2gtk-4.0" "webkit2gtk-4.1"
+    done
+  '';
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/deej
+  '';
+
+  meta = with lib; {
+    description = "Open-source hardware volume mixer for Windows and Linux";
+    longDescription = ''
+      deej is an open-source hardware volume mixer for Windows and Linux.
+      It lets you use real-world sliders (potentiometers) to control the
+      volume of individual apps (like Discord, Spotify and Games) independently.
+    '';
+    homepage = "https://github.com/omriharel/deej";
+    license = lib.licenses.mit;
+    maintainers = with maintainers; [ swaggeroo ];
+    platforms = platforms.linux;
+    mainProgram = "deej";
+  };
+}
