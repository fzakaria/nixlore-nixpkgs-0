From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canoe: init at 0.5.1
Date: Thu, 09 Jul 2026 19:33:14 +0000
Message-ID: <540094.patch.5d9cc333bd88@nixpkgs.nixlore.dev>
In-Reply-To: <540094@nixpkgs.nixlore.dev>
References: <540094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540094/commits/5d9cc333bd88960cabdc6b4fcca08cea74057125
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canoe/package.nix | 61 +++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ca/canoe/package.nix

diff --git a/pkgs/by-name/ca/canoe/package.nix b/pkgs/by-name/ca/canoe/package.nix
new file mode 100644
index 000000000000..1d14de135dfc
--- /dev/null
+++ b/pkgs/by-name/ca/canoe/package.nix
@@ -0,0 +1,61 @@
+{
+  river,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  wayland,
+  libxkbcommon,
+  freetype,
+  fontconfig,
+  makeDesktopItem,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "canoe";
+  version = "0.5.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "roblillack";
+    repo = "canoe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oHaoeLQhj0L+1URXIrgfuFkAScXVVWqDiGdxq14zUqI=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    wayland
+    libxkbcommon
+    freetype
+    fontconfig
+  ];
+
+  cargoHash = "sha256-qMzqyZ6dSyIYhsXBjvtSiX4pptKP+6G3fze8NSPeza4=";
+
+  postInstall =
+    let
+      desktopItem = makeDesktopItem {
+        name = "canoe";
+        desktopName = "Canoe";
+        comment = finalAttrs.meta.description;
+        exec = "${lib.getExe river} -c ${finalAttrs.meta.mainProgram}";
+      };
+    in
+    ''
+      install -Dm644 ${desktopItem}/share/applications/canoe.desktop -t $out/share/wayland-sessions/
+    '';
+  passthru.providedSessions = [ "canoe" ];
+
+  meta = {
+    mainProgram = "canoe";
+    description = "Stacking window manager for the River Wayland compositor, written in Rust";
+    homepage = "https://github.com/roblillack/canoe";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ astro ];
+  };
+})
