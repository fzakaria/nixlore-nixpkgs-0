From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitpulsar: init at 1.3.1
Date: Tue, 18 Aug 2026 18:35:18 +0000
Message-ID: <554013.patch.26a12e9c5251@nixpkgs.nixlore.dev>
In-Reply-To: <554013@nixpkgs.nixlore.dev>
References: <554013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554013/commits/26a12e9c525162fc7bba6a945dc7aabd08914611
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitpulsar/package.nix | 73 +++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitpulsar/package.nix

diff --git a/pkgs/by-name/gi/gitpulsar/package.nix b/pkgs/by-name/gi/gitpulsar/package.nix
new file mode 100644
index 000000000000..9361e37f9218
--- /dev/null
+++ b/pkgs/by-name/gi/gitpulsar/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  pkg-config,
+  wrapGAppsHook4,
+  gtk4,
+  libadwaita,
+  glib,
+  cairo,
+  pango,
+  git,
+  openssl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "gitpulsar";
+  version = "1.3.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "ilshat-apps";
+    repo = "gitpulsar";
+    tag = "v${version}";
+    hash = "sha256-TjfCZ7u8OgPJcgwoizfEcojYD1RJXyLejHVvlkTHseE=";
+  };
+
+  cargoHash = "sha256-/+Ol4dsTEBgAUmGyE0rmkI56zjL6giSwoZ1VWFnDKrM=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    glib
+    cairo
+    pango
+    openssl
+  ];
+
+  doCheck = false;
+
+  postInstall = ''
+    install -Dm644 data/io.gitlab.ilshat_apps.gitpulsar.desktop $out/share/applications/io.gitlab.ilshat_apps.gitpulsar.desktop
+    install -Dm644 data/io.gitlab.ilshat_apps.gitpulsar.metainfo.xml $out/share/metainfo/io.gitlab.ilshat_apps.gitpulsar.metainfo.xml
+    install -Dm644 data/icons/hicolor/scalable/apps/io.gitlab.ilshat_apps.gitpulsar.svg $out/share/icons/hicolor/scalable/apps/io.gitlab.ilshat_apps.gitpulsar.svg
+
+    for icon in data/icons/hicolor/scalable/actions/*.svg; do
+      install -Dm644 "$icon" "$out/share/icons/hicolor/scalable/actions/$(basename "$icon")"
+    done
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ git ]}"
+    )
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast, native Git client for GNOME";
+    homepage = "https://gitlab.com/ilshat-apps/gitpulsar";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ rachalaraj ];
+    mainProgram = "gitpulsar-gtk";
+  };
+}
