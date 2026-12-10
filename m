From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cosmic-theme-bundles: init at 0-unstable-2026-12-10
Date: Thu, 10 Dec 2026 18:19:47 +0000
Message-ID: <600449.patch.bf44c55cc1a9@nixpkgs.nixlore.dev>
In-Reply-To: <600449@nixpkgs.nixlore.dev>
References: <600449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600449/commits/bf44c55cc1a9768986536214daf03a73c8adcf51
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210181947.iI6gXgITyqyDs_4uU2So0nIkgpj4JHaP5yJjr3XG06A@z>

---
 .../co/cosmic-theme-bundles/package.nix       | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-theme-bundles/package.nix

diff --git a/pkgs/by-name/co/cosmic-theme-bundles/package.nix b/pkgs/by-name/co/cosmic-theme-bundles/package.nix
new file mode 100644
index 000000000000..1e933e30d0d2
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-theme-bundles/package.nix
@@ -0,0 +1,55 @@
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
+  postPatch = ''
+    for schema in resources/default_schema/*.Background/v1/base; do
+      substituteInPlace "$schema" \
+        --replace-fail '/usr/share/backgrounds/cosmic' '${placeholder "out"}/share/backgrounds/cosmic'
+    done
+  '';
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
