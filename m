From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niri-taskbar: init at 0.4.0+niri.25.11
Date: Thu, 27 Nov 2025 14:00:08 +0000
Message-ID: <465614.patch.603994374b2d@nixpkgs.nixlore.dev>
In-Reply-To: <465614@nixpkgs.nixlore.dev>
References: <465614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465614/commits/603994374b2d37e757f98c2e1c31c1325d5f9178
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niri-taskbar/package.nix | 43 ++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ni/niri-taskbar/package.nix

diff --git a/pkgs/by-name/ni/niri-taskbar/package.nix b/pkgs/by-name/ni/niri-taskbar/package.nix
new file mode 100644
index 000000000000..01fc6b889be2
--- /dev/null
+++ b/pkgs/by-name/ni/niri-taskbar/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  pkg-config,
+  rustPlatform,
+  fetchFromGitHub,
+  pango,
+  gdk-pixbuf,
+  atk,
+  gtk3,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "niri-taskbar";
+  version = "0.4.0+niri.25.11";
+
+  src = fetchFromGitHub {
+    owner = "lawngnome";
+    repo = "niri-taskbar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aE5v94AA6bC0CP8pv/SPBxGKpkH+GxR/p7hTKXlvk3E=";
+  };
+
+  cargoHash = "sha256-WRc1+ZVhiIfmLHaczAPq21XudI08CgVhlIhVcf0rmSw=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    pango
+    gdk-pixbuf
+    atk
+    gtk3
+  ];
+
+  meta = {
+    description = "A taskbar for the niri compositor";
+    homepage = "https://github.com/lawngnome/niri-taskbar";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ luochen1990 ];
+    platforms = lib.platforms.linux;
+  };
+})
