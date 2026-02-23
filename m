From: "asteriau" <dorahaladita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] paradise-gtk: init at 0-unstable-2022-06-13
Date: Mon, 23 Feb 2026 09:17:27 +0000
Message-ID: <493252.patch.1dd1c3c2f5dd@nixpkgs.nixlore.dev>
In-Reply-To: <493252@nixpkgs.nixlore.dev>
References: <493252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493252/commits/1dd1c3c2f5dd3af582a6db2ddfe3f6431ef1eb78
X-GitHub-Login: asteriau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paradise-gtk/package.nix | 41 ++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/pa/paradise-gtk/package.nix

diff --git a/pkgs/by-name/pa/paradise-gtk/package.nix b/pkgs/by-name/pa/paradise-gtk/package.nix
new file mode 100644
index 000000000000..1ceab1a826cb
--- /dev/null
+++ b/pkgs/by-name/pa/paradise-gtk/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+}:
+
+buildNpmPackage rec {
+  pname = "paradise-gtk";
+  version = "0-unstable-2022-06-13"; # No release, use commit's date
+
+  src = fetchFromGitHub {
+    owner = "paradise-theme";
+    repo = "gtk";
+    rev = "19afc8d54a96a2be5b5cf878ad988a0e0afba284";
+    hash = "sha256-NXP2h/qXqLy9tQ+TQ+zuXFP4syywIj34k+Fts/mUqps="; # This should be fine since repo is basically abandoned
+  };
+
+  npmDepsHash = "sha256-PEXClnWZHmO3pdES6QcAGXBUhBklsdFqz1LjnFMtcs4=";
+
+  npmBuildScript = "build";
+
+  installPhase = ''
+    runHook preInstall
+
+    themeDir=$out/share/themes/paradise
+    mkdir -p "$themeDir"
+
+    install -m 0644 index.theme "$themeDir"
+    cp -r assets gtk-3.0 "$themeDir"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Paradise GTK theme";
+    homepage = "https://github.com/paradise-theme/gtk";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.asteriau ];
+  };
+}
