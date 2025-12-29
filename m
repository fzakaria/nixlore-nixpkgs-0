From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] loops: init
Date: Mon, 29 Dec 2025 02:03:52 +0000
Message-ID: <474938.patch.8b54006fad18@nixpkgs.nixlore.dev>
In-Reply-To: <474938@nixpkgs.nixlore.dev>
References: <474938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474938/commits/8b54006fad18d04b0ce3f666e79036ebb9df0680
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not getting very far...

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/lo/loops/package.nix | 48 +++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/lo/loops/package.nix

diff --git a/pkgs/by-name/lo/loops/package.nix b/pkgs/by-name/lo/loops/package.nix
new file mode 100644
index 000000000000..1c0363f060ec
--- /dev/null
+++ b/pkgs/by-name/lo/loops/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  php,
+  fetchNpmDeps,
+  npmHooks,
+  nodejs,
+  nix-update-script,
+}:
+
+php.buildComposerProject2 (finalAttrs: {
+  pname = "loops";
+  version = "1.0.0-beta.6";
+
+  src = fetchFromGitHub {
+    owner = "joinloops";
+    repo = "loops-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jJf1sFJs5TE9DRgnTAvtNawt1ROjtCuToAJAB+jmoy4=";
+  };
+
+  vendorHash = "sha256-oFowe5W0Hpjl3l/mG70bs7tcfSNeh+7hd1Xc8GLfb60=";
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-+NsMTPKMShajCIzCjLhV4UHZ6rJlOBT12vi61p4fAT0=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    npmHooks.npmBuildHook
+    npmHooks.npmInstallHook
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Federated image sharing platform";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://pixelfed.org/";
+    maintainers = [ ];
+    platforms = php.meta.platforms;
+  };
+})
+
