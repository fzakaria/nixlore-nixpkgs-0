From: "rokuroo171" <mrakkakhairilazwar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glean: init at 1.5.0
Date: Wed, 02 Sep 2026 10:51:52 +0000
Message-ID: <559097.patch.e2ccc938c771@nixpkgs.nixlore.dev>
In-Reply-To: <559097@nixpkgs.nixlore.dev>
References: <559097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559097/commits/e2ccc938c7719f22d8ad74c3ea4d864905dba317
X-GitHub-Login: rokuroo171
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glean/package.nix | 61 +++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/gl/glean/package.nix

diff --git a/pkgs/by-name/gl/glean/package.nix b/pkgs/by-name/gl/glean/package.nix
new file mode 100644
index 000000000000..08c4816fa69a
--- /dev/null
+++ b/pkgs/by-name/gl/glean/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  npmHooks,
+  nodejs,
+  fetchNpmDeps,
+  pkg-config,
+  gtk3,
+  webkitgtk_4_1,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "glean";
+  version = "1.5.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rokuroo171";
+    repo = "glean";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-frdwT4wodBHOAChOxXhzLwDNOON03YtWBy19wWtZZTQ=";
+  };
+
+  vendorHash = "sha256-0wokAwAd41GL/KK339fnmjQa8/mEeySg8J2Pcn+lmP8=";
+
+  npmDeps = fetchNpmDeps {
+    name = "glean-frontend-deps";
+    src = "${finalAttrs.src}/frontend";
+    hash = "sha256-MOEW3oPuZuQq/xR6fnNs0/yKtbFsH6d56aY8OGJ0ZuE=";
+  };
+
+  npmRoot = "frontend";
+
+  nativeBuildInputs = [
+    npmHooks.npmConfigHook
+    nodejs
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk3
+    webkitgtk_4_1
+  ];
+
+  preBuild = ''
+    pushd frontend
+    npm run build
+    popd
+  '';
+
+  meta = {
+    description = "Note-taking app with a constellation-based night-sky UI";
+    homepage = "https://github.com/rokuroo171/glean";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "glean";
+    maintainers = with lib.maintainers; [ rokuroo171 ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
