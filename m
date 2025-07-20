From: "Hendrik Sokolowski" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [Backport release-25.05] solidtime-desktop: init at 0.0.39
Date: Sun, 20 Jul 2025 18:53:13 +0000
Message-ID: <426992.patch.215a40ec5742@nixpkgs.nixlore.dev>
In-Reply-To: <426992@nixpkgs.nixlore.dev>
References: <426992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426992/commits/215a40ec5742e70c17d9af8e5a2113416ef0af7a
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solidtime-desktop/package.nix | 64 +++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/so/solidtime-desktop/package.nix

diff --git a/pkgs/by-name/so/solidtime-desktop/package.nix b/pkgs/by-name/so/solidtime-desktop/package.nix
new file mode 100644
index 000000000000..7ffc09da5415
--- /dev/null
+++ b/pkgs/by-name/so/solidtime-desktop/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  fetchFromGitHub,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  electron,
+}:
+
+buildNpmPackage rec {
+  pname = "solidtime-desktop";
+  version = "0.0.39";
+
+  src = fetchFromGitHub {
+    owner = "solidtime-io";
+    repo = "solidtime-desktop";
+    rev = "v${version}";
+    hash = "sha256-d3DPPVo3+NiZWCpk2NkHhlIpfl6JvMaGEdfh70XpkKA=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      copyDesktopItems
+    ];
+
+  npmDepsHash = "sha256-6Fmh4XIfVC+t3WOfKZy1QLRjzZV/Oe0q9LJ/2E34ATU=";
+
+  makeCacheWritable = true;
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+
+  postInstall = ''
+    mkdir -p $out/opt
+    cp -a . $out/opt/solidtime-desktop
+
+    makeWrapper ${lib.getExe electron} $out/bin/solidtime-desktop \
+      --add-flags $out/opt/solidtime-desktop
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "solidtime-desktop";
+      exec = "solidtime-desktop %U";
+      icon = "solidtime-desktop";
+      desktopName = "Solidtime Desktop";
+      comment = meta.description;
+      categories = [ "Utility" ];
+      mimeTypes = [ "x-scheme-handler/solidtime" ];
+      terminal = false;
+    })
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/solidtime-io/solidtime-desktop/releases/tag/${src.rev}";
+    description = "Solidtime Desktop application powered by Electron";
+    homepage = "https://github.com/solidtime-io/solidtime-desktop";
+    license = licenses.agpl3Only;
+    mainProgram = "solidtime-desktop";
+    maintainers = [ maintainers.hensoko ];
+    platforms = platforms.linux;
+  };
+}
