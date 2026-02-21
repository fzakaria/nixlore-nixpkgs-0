From: "Ilia" <istudyatuni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar-niri-windows: init at 2.3.1
Date: Sat, 21 Feb 2026 10:25:20 +0000
Message-ID: <492718.patch.7297b338d0f8@nixpkgs.nixlore.dev>
In-Reply-To: <492718@nixpkgs.nixlore.dev>
References: <492718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492718/commits/7297b338d0f80c61dcc0d1d49ce39b2728cd4471
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wa/waybar-niri-windows/package.nix        | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/wa/waybar-niri-windows/package.nix

diff --git a/pkgs/by-name/wa/waybar-niri-windows/package.nix b/pkgs/by-name/wa/waybar-niri-windows/package.nix
new file mode 100644
index 000000000000..8f79f6c228ba
--- /dev/null
+++ b/pkgs/by-name/wa/waybar-niri-windows/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  nix-update-script,
+  buildGoModule,
+  fetchFromGitHub,
+  gtk3,
+  pkg-config,
+}:
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "waybar-niri-windows";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    owner = "calico32";
+    repo = "waybar-niri-windows";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-bnPxKRugnIGj/Od8R+6PAl0MRhhl361H9rYydCWQ/yw=";
+  };
+
+  vendorHash = "sha256-jK87vZYfUe8znk65SmJ1mN8qP5K3dtt950hKGWTYXs4=";
+
+  buildInputs = [
+    gtk3
+  ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  # use custom command because when setting GOFLAGS evaluation fails, but .so file is needed
+  buildPhase = ''
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib
+    mv waybar-niri-windows.so $out/lib
+    ln -s $out/lib/waybar-niri-windows.so $out/lib/plugin.so
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Niri window minimap/focus indicator for Waybar";
+    homepage = "https://github.com/calico32/waybar-niri-windows";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ istudyatuni ];
+  };
+})
