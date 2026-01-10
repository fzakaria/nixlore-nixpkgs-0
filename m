From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gst-thumbnailers: init at 1.0.alpha.1
Date: Sat, 10 Jan 2026 02:01:21 +0000
Message-ID: <478601.patch.4e5d418a4777@nixpkgs.nixlore.dev>
In-Reply-To: <478601@nixpkgs.nixlore.dev>
References: <478601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478601/commits/4e5d418a47773e9c804abe3acf39e1b2d9b9252a
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gst-thumbnailers/package.nix | 67 ++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/gs/gst-thumbnailers/package.nix

diff --git a/pkgs/by-name/gs/gst-thumbnailers/package.nix b/pkgs/by-name/gs/gst-thumbnailers/package.nix
new file mode 100644
index 000000000000..3b84499f8a7c
--- /dev/null
+++ b/pkgs/by-name/gs/gst-thumbnailers/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  rustPlatform,
+  meson,
+  ninja,
+  pkg-config,
+  cargo,
+  rustc,
+  wrapGAppsNoGuiHook,
+  gst_all_1,
+  fontconfig,
+  libglycin,
+  glycin-loaders,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gst-thumbnailers";
+  version = "1.0.alpha.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "gst-thumbnailers";
+    tag = finalAttrs.version;
+    hash = "sha256-LOdD8ECSK+QuXkE8jjIg5IfZSQ5FcIi3hmZ2vAaaBKI=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-PIqEEijKe+wsX6idqoIB591h1Yj4mixwXDKDN4caO9I=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    wrapGAppsNoGuiHook
+  ];
+
+  buildInputs = [
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    fontconfig
+    libglycin
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
+    )
+  '';
+
+  meta = {
+    description = "Generate thumbnailer for video and audio files";
+    homepage = "https://gitlab.gnome.org/GNOME/gst-thumbnailers";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.aleksana ];
+    platforms = lib.platforms.linux;
+  };
+})
