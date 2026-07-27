From: "Jacob Zak" <jagu.sayan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scryer: init at 0.17.2
Date: Mon, 27 Jul 2026 14:48:12 +0000
Message-ID: <546327.patch.e3f996ad9deb@nixpkgs.nixlore.dev>
In-Reply-To: <546327@nixpkgs.nixlore.dev>
References: <546327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546327/commits/e3f996ad9deb24485afac2a692c53ab8b629c73d
X-GitHub-Login: jagu-sayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scryer/package.nix | 62 ++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/sc/scryer/package.nix

diff --git a/pkgs/by-name/sc/scryer/package.nix b/pkgs/by-name/sc/scryer/package.nix
new file mode 100644
index 000000000000..4551b51a7b41
--- /dev/null
+++ b/pkgs/by-name/sc/scryer/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  buildNpmPackage,
+  nodejs,
+  nix-update-script,
+  nasm,
+}:
+let
+  pname = "scryer";
+  version = "0.17.2";
+
+  src = fetchFromGitHub {
+    owner = "scryer-media";
+    repo = "scryer";
+    tag = "scryer-v${version}";
+    hash = "sha256-zIz9qsH+nTgfrpE6Aikd/fVp0wfTSzKQdE6clpVejy8=";
+  };
+
+  webui = buildNpmPackage {
+    pname = "scryer-webui";
+    inherit version src nodejs;
+
+    sourceRoot = "${src.name}/apps/scryer-web";
+
+    npmDepsHash = "sha256-5vKgjayikva5RxF7C8vI+iwRHs1fXV2QG55rpL51KaA=";
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r dist/* $out/
+      runHook postInstall
+    '';
+  };
+in
+rustPlatform.buildRustPackage {
+  inherit pname version src;
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-82AQ90QHNpTExip9y/Lp7I1UNIYNdrnmLHTYNtObTYM=";
+
+  nativeBuildInputs = [ nasm ];
+
+  preConfigure = ''
+    export SCRYER_EMBED_UI_DIR=${webui}
+  '';
+
+  passthru = {
+    inherit webui;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Self-hosted media management application for movies, TV series, and anime";
+    homepage = "https://www.scryer.media";
+    changelog = "https://github.com/scryer-media/scryer/releases/tag/${src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ jagu-sayan ];
+    mainProgram = "scryer";
+  };
+}
