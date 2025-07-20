From: "25huizengek1" <25huizengek1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginx-ui: init at 2.1.17
Date: Sun, 20 Jul 2025 23:22:12 +0000
Message-ID: <427034.patch.008779d56dd8@nixpkgs.nixlore.dev>
In-Reply-To: <427034@nixpkgs.nixlore.dev>
References: <427034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427034/commits/008779d56dd84b5b26de5c33850795b27d32a396
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/nginx-ui/package.nix | 64 ++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ng/nginx-ui/package.nix

diff --git a/pkgs/by-name/ng/nginx-ui/package.nix b/pkgs/by-name/ng/nginx-ui/package.nix
new file mode 100644
index 000000000000..8214f1319e5d
--- /dev/null
+++ b/pkgs/by-name/ng/nginx-ui/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nodejs,
+  pnpm_10,
+}:
+
+let
+  pnpm = pnpm_10;
+in
+buildGoModule (finalAttrs: {
+  pname = "nginx-ui";
+  version = "2.1.17";
+
+  src = fetchFromGitHub {
+    owner = "0xJacky";
+    repo = "nginx-ui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jFxklALQqrwDchjTYRTbuexJnQH/cAAMJCEzERKGtZs=";
+  };
+
+  vendorHash = "sha256-ThRV7Z6CM22iYE1uAjVoiDnlCI1+oqyA4t4gyGQEzjk=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X 'github.com/0xJacky/Nginx-UI/settings.buildTime=0'"
+  ];
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 2;
+    hash = "sha256-ozJw9MOJSnNRSKqHBIBsuY9GmbbJm4DGeWOrax3UkmU=";
+    sourceRoot = "${finalAttrs.src.name}/app";
+  };
+
+  pnpmRoot = "app";
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm.configHook
+  ];
+
+  overrideModAttrs = _finalModAttrs: _prevModAttrs: {
+    inherit (finalAttrs) pnpmDeps pnpmRoot;
+  };
+
+  preBuild = ''
+    pushd app
+    pnpm build
+    popd
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "Yet another WebUI for Nginx";
+    homepage = "https://github.com/0xJacky/nginx-ui";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ huizengek ];
+    mainProgram = "Nginx-UI";
+  };
+})
