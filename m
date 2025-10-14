From: "Tom Vincent" <git@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich-kiosk: init at 0.25.0
Date: Tue, 14 Oct 2025 10:54:53 +0000
Message-ID: <451925.patch.e25088272415@nixpkgs.nixlore.dev>
In-Reply-To: <451925@nixpkgs.nixlore.dev>
References: <451925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451925/commits/e25088272415352af572a1a79d775c3a49f429ad
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  6 ++
 pkgs/by-name/im/immich-kiosk/package.nix | 92 ++++++++++++++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/im/immich-kiosk/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fa21e0a5e200..f391ea66c9d5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26206,6 +26206,12 @@
     githubId = 48209000;
     name = "Anna Gillert";
   };
+  tlvince = {
+    email = "nixos@tlvince.com";
+    github = "tlvince";
+    githubId = 323761;
+    name = "Tom Vincent";
+  };
   tm-drtina = {
     email = "tm.drtina@gmail.com";
     github = "tm-drtina";
diff --git a/pkgs/by-name/im/immich-kiosk/package.nix b/pkgs/by-name/im/immich-kiosk/package.nix
new file mode 100644
index 000000000000..2d8ec6500313
--- /dev/null
+++ b/pkgs/by-name/im/immich-kiosk/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nodejs,
+  pnpm_9,
+}:
+
+buildGoModule rec {
+  pname = "immich-kiosk";
+  version = "0.25.0";
+
+  src = fetchFromGitHub {
+    owner = "damongolding";
+    repo = "immich-kiosk";
+    tag = "v${version}";
+    hash = "sha256-p/DP0rTO+1CVtREAIcP43mTd5zeeQaYRM2BlfqCfUm4=";
+  };
+
+  # Remove pnpm-workspace.yaml as it causes monorepo detection issues
+  # Delete vendor directory to regenerate it consistently across platforms
+  postPatch = ''
+    rm -f frontend/pnpm-workspace.yaml
+    rm -rf vendor
+  '';
+  vendorHash = "sha256-kVyAGBOTgfvddsGlT4/wCnK9YYuks0OplUE3Z124z1k=";
+
+  pnpmDeps = pnpm_9.fetchDeps {
+    inherit pname version src;
+    sourceRoot = "${src.name}/frontend";
+    hash = "sha256-Gqd63bsipy/zpY75krSsQeaMsTpbNg8w0VIu7JYyv/k=";
+    fetcherVersion = 2;
+    postPatch = ''
+      rm -f pnpm-workspace.yaml
+    '';
+  };
+
+  # Frontend is in a subdirectory
+  pnpmRoot = "frontend";
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_9.configHook
+  ];
+
+  # Generate templ templates during vendor hash calculation
+  # Don't run pnpm in this phase - filter out pnpm.configHook
+  overrideModAttrs = oldAttrs: {
+    nativeBuildInputs = builtins.filter (drv: drv != pnpm_9.configHook) (
+      oldAttrs.nativeBuildInputs or [ ]
+    );
+    preBuild = ''
+      go run github.com/a-h/templ/cmd/templ generate
+    '';
+  };
+
+  # Generate templ templates and build frontend assets before Go build
+  # Frontend assets are embedded into the binary via go:embed
+  preBuild = ''
+    go run github.com/a-h/templ/cmd/templ generate
+
+    pushd frontend
+    pnpm build
+    popd
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  # Tests require network access to an Immich server
+  doCheck = false;
+
+  meta = {
+    description = "Lightweight slideshow for running on kiosk devices and browsers that uses Immich as a data source";
+    longDescription = ''
+      Immich Kiosk is a lightweight slideshow for running on kiosk devices and
+      browsers that uses Immich as a data source. It displays photos and videos
+      from your Immich server in a configurable slideshow format, perfect for
+      digital photo frames and kiosk displays.
+
+      This is not an official Immich project and is not affiliated with Immich.
+    '';
+    homepage = "https://github.com/damongolding/immich-kiosk";
+    changelog = "https://github.com/damongolding/immich-kiosk/releases/tag/v${version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ tlvince ];
+    mainProgram = "immich-kiosk";
+  };
+}
