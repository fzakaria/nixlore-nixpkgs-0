From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] drasl: init at 3.4.2
Date: Fri, 16 Jan 2026 13:41:41 +0000
Message-ID: <480696.patch.2dab6c66aab2@nixpkgs.nixlore.dev>
In-Reply-To: <480696@nixpkgs.nixlore.dev>
References: <480696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480696/commits/2dab6c66aab283978225e01ef24fda9c751e3e21
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/dr/drasl/package.nix | 67 +++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/dr/drasl/package.nix

diff --git a/pkgs/by-name/dr/drasl/package.nix b/pkgs/by-name/dr/drasl/package.nix
new file mode 100644
index 000000000000..77963d2fafde
--- /dev/null
+++ b/pkgs/by-name/dr/drasl/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  npmHooks,
+  go-swag,
+  nodejs,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "drasl";
+  version = "3.4.2";
+
+  src = fetchFromGitHub {
+    owner = "unmojang";
+    repo = "drasl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SOH6WXhBBx5JShr18Q0SyDFYVE7LMRUONdCJ1NB2HRQ=";
+  };
+
+  nativeBuildInputs = [
+    go-swag
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-L0y04zLgno5kKUACyokma8uk/fNY2mwdMwsq217SCqI=";
+  };
+
+  vendorHash = "sha256-4Rk59bnDFYpraoGvkBUW6Z5fiXUmm2RLwS1wxScWAMQ=";
+
+  overrideModAttrs = oldAttrs: {
+    nativeBuildInputs = lib.filter (drv: drv != npmHooks.npmConfigHook) oldAttrs.nativeBuildInputs;
+    preBuild = null;
+  };
+
+  postPatch = ''
+    substituteInPlace build_config.go --replace-fail "\"/usr/share/drasl\"" "\"$out/share/drasl\""
+  '';
+
+  preBuild = ''
+    make prebuild
+  '';
+
+  postInstall = ''
+    mkdir -p "$out/share/drasl"
+    cp -R ./{assets,view,public,locales} "$out/share/drasl"
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Yggdrasil-compatible API server for Minecraft";
+    homepage = "https://github.com/unmojang/drasl";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      evan-goode
+      ungeskriptet
+    ];
+    mainProgram = "drasl";
+  };
+})
