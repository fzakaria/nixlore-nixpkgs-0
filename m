From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] legejo: init at 1.51.0
Date: Fri, 04 Dec 2026 08:01:55 +0000
Message-ID: <597395.patch.d064469bc91b@nixpkgs.nixlore.dev>
In-Reply-To: <597395@nixpkgs.nixlore.dev>
References: <597395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597395/commits/d064469bc91b196f41551b926d12286cd91fd24e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/legejo/legejo-web.nix | 20 +++++++++
 pkgs/by-name/le/legejo/package.nix    | 62 +++++++++++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/le/legejo/legejo-web.nix
 create mode 100644 pkgs/by-name/le/legejo/package.nix

diff --git a/pkgs/by-name/le/legejo/legejo-web.nix b/pkgs/by-name/le/legejo/legejo-web.nix
new file mode 100644
index 000000000000..fcc28956519f
--- /dev/null
+++ b/pkgs/by-name/le/legejo/legejo-web.nix
@@ -0,0 +1,20 @@
+{
+  buildNpmPackage,
+  legejo,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "legejo-web";
+  inherit (legejo) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/web";
+
+  npmDepsHash = "sha256-NkivCOohVf0ZR1WmqjgOPbqbOP6xjQJ56TjpK4M7v3w=";
+
+  installPhase = ''
+    cp -r build $out
+  '';
+
+  meta = legejo.meta // {
+    description = "web frontend dependency for legejo";
+  };
+})
diff --git a/pkgs/by-name/le/legejo/package.nix b/pkgs/by-name/le/legejo/package.nix
new file mode 100644
index 000000000000..52ff783db59f
--- /dev/null
+++ b/pkgs/by-name/le/legejo/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  sqlite,
+  kepubify,
+  makeBinaryWrapper,
+  callPackage,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "legejo";
+  version = "1.51.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jularboolean";
+    repo = "legejo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ym8AqiIxVgPcYb+yHKy45UmKUjNNg0F5uVKYiiP4yi4=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/server";
+
+  cargoHash = "sha256-ZFFhTeOSy+lczL1jfG+3wpiTMdHyvffgdT3uVGFgfoI=";
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    sqlite
+  ];
+
+  nativeCheckInputs = [
+    kepubify # needed for kobo::tests::kepubify_does_not_inherit_the_servers_secrets
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/legejo \
+      --set LEGEJO_WEB_DIR ${finalAttrs.passthru.legejo-web}
+  '';
+
+  passthru = {
+    legejo-web = callPackage ./legejo-web.nix { legejo = finalAttrs.finalPackage; };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "legejo-web"
+      ];
+    };
+  };
+
+  meta = {
+    description = "A self-hosted e-book library with OPDS, Kobo sync, KOReader sync and ActivityPub federation";
+    homepage = "https://legejo.se";
+    changelog = "https://github.com/jularboolean/legejo/releases/tag/v${finalAttrs.version}";
+    mainProgram = "legejo";
+    maintainers = [ lib.maintainers.quantenzitrone ];
+    license = lib.licenses.agpl3Only;
+  };
+})
