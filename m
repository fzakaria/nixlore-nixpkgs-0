From: "lzcunt" <lzcunt@rawr.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ralsei-cursor: init at 0-unstable-2026-10-02
Date: Thu, 12 Nov 2026 17:56:23 +0000
Message-ID: <587284.patch.13c39952a92c@nixpkgs.nixlore.dev>
In-Reply-To: <587284@nixpkgs.nixlore.dev>
References: <587284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587284/commits/13c39952a92ced724458b1f4283db1140fbdb2b8
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ralsei-cursor/package.nix | 37 +++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ra/ralsei-cursor/package.nix

diff --git a/pkgs/by-name/ra/ralsei-cursor/package.nix b/pkgs/by-name/ra/ralsei-cursor/package.nix
new file mode 100644
index 000000000000..7df71026ca4d
--- /dev/null
+++ b/pkgs/by-name/ra/ralsei-cursor/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "ralsei-cursor";
+  version = "0-unstable-2026-10-02";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rmarkus231";
+    repo = "ralseiCursor";
+    rev = "76e7cf7176a28bb02aa2fc71b98c34d37479f539";
+    hash = "sha256-1dk1ALIbuCXRfNOU2ShXEj5lTwgVTTa6uXjczBBXl88=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D index.theme $out/share/icons/ralseiCursor/index.theme
+    cp -r cursors $out/share/icons/ralseiCursor/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Ralsei X11 cursor theme";
+    homepage = "https://github.com/rmarkus231/ralseiCursor";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ lzcunt ];
+    platforms = lib.platforms.linux;
+  };
+}
