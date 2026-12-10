From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cosmic-theme-bundles: init at 0-unstable-2026-12-10
Date: Thu, 10 Dec 2026 18:19:47 +0000
Message-ID: <600449.patch.1d1601d695c3@nixpkgs.nixlore.dev>
In-Reply-To: <600449@nixpkgs.nixlore.dev>
References: <600449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600449/commits/1d1601d695c308e54c3cc9209ca59dcc97b99828
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/cosmic-theme-bundles/package.nix       | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-theme-bundles/package.nix

diff --git a/pkgs/by-name/co/cosmic-theme-bundles/package.nix b/pkgs/by-name/co/cosmic-theme-bundles/package.nix
new file mode 100644
index 000000000000..43b5fd7734c5
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-theme-bundles/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  just,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "cosmic-theme-bundles";
+  version = "0-unstable-2026-12-10";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "cosmic-theme-bundles";
+    rev = "c5eb213bb254737c3136c68a6dc32c64269e8c29";
+    fetchLFS = true;
+    hash = "sha256-aKqgMMtFgx4pU1DzuJwktuVfhEXXK0ogRxS7zUlrFM0=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ just ];
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Theme bundles for the COSMIC Desktop Environment";
+    homepage = "https://github.com/pop-os/cosmic-theme-bundles";
+    license =
+      with lib.licenses;
+      AND [
+        cc-by-sa-40 # artwork and icon assets
+        gpl3Only # theme configuration and scripts
+      ];
+    teams = [ lib.teams.cosmic ];
+    platforms = lib.platforms.linux;
+  };
+})
