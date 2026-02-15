From: "GRAnimated" <devin@nhscan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add `file-preview-daemon`
Date: Sun, 15 Feb 2026 05:50:29 +0000
Message-ID: <490579.patch.4928037a6cd1@nixpkgs.nixlore.dev>
In-Reply-To: <490579@nixpkgs.nixlore.dev>
References: <490579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490579/commits/4928037a6cd18ba10fca2156ef14b4be0a1cf6e6
X-GitHub-Login: GRAnimated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fi/file-preview-daemon/package.nix        | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/fi/file-preview-daemon/package.nix

diff --git a/pkgs/by-name/fi/file-preview-daemon/package.nix b/pkgs/by-name/fi/file-preview-daemon/package.nix
new file mode 100644
index 000000000000..e184ccc3c0ad
--- /dev/null
+++ b/pkgs/by-name/fi/file-preview-daemon/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, gtk4
+, gtk4-layer-shell
+, wl-clipboard
+, hyprland
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "file-preview-daemon";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "areofyl";
+    repo = "file-preview-daemon";
+    rev = "168aa36d9c4af7123d301ce6ee5b415f926c01e7";
+    sha256 = "sha256-6VvD36dJhhza6vR9V8dUj+calZsHHhNgbUhFxd/7A4k=";
+  };
+
+  cargoHash = "sha256-cZiWksVePRYe5fEv+FspMDmp02qVRg2EOCkDY4MedSA=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk4
+    gtk4-layer-shell
+  ];
+
+  propagatedBuildInputs = [
+    wl-clipboard
+    hyprland
+  ];
+
+  meta = with lib; {
+    description = "File preview daemon for Waybar — shows new files and lets you drag-and-drop them";
+    homepage = "https://github.com/areofyl/file-preview-daemon";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ ];
+  };
+}
