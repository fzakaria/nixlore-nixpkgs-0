From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasmavantage: init at 0.30
Date: Mon, 18 May 2026 04:37:06 +0000
Message-ID: <521436.patch.e283f394496a@nixpkgs.nixlore.dev>
In-Reply-To: <521436@nixpkgs.nixlore.dev>
References: <521436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521436/commits/e283f394496a291f60a496638d7a076e7aa47e64
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasmavantage/package.nix | 41 +++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasmavantage/package.nix

diff --git a/pkgs/by-name/pl/plasmavantage/package.nix b/pkgs/by-name/pl/plasmavantage/package.nix
new file mode 100644
index 000000000000..dfc6c10b34c3
--- /dev/null
+++ b/pkgs/by-name/pl/plasmavantage/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "plasmavantage";
+  version = "0.30";
+  src = fetchFromGitLab {
+    owner = "Scias";
+    repo = "plasmavantage";
+    tag = finalAttrs.version;
+    hash = "sha256-++WewCzTWGrMTXhBQQ339W/bDgKO040xeBNhozljsko=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/plasma/plasmoids
+    cp -r $src/package $out/share/plasma/plasmoids/com.gitlab.scias.plasmavantage
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plasmoid for controlling certain features of Lenovo laptops";
+    homepage = "https://gitlab.com/Scias/plasmavantage";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ ccicnce113424 ];
+    platforms = lib.platforms.linux;
+  };
+})
