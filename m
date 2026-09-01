From: "rokuroo171" <mrakkakhairilazwar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glean: init at 1.5.0
Date: Tue, 01 Sep 2026 04:25:05 +0000
Message-ID: <558662.patch.00baa0c882c1@nixpkgs.nixlore.dev>
In-Reply-To: <558662@nixpkgs.nixlore.dev>
References: <558662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558662/commits/00baa0c882c1aae41f3e81ebf26617105ccf5946
X-GitHub-Login: rokuroo171
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glean/package.nix | 51 +++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100755 pkgs/by-name/gl/glean/package.nix

diff --git a/pkgs/by-name/gl/glean/package.nix b/pkgs/by-name/gl/glean/package.nix
new file mode 100755
index 000000000000..159a9f20cc07
--- /dev/null
+++ b/pkgs/by-name/gl/glean/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  npmHooks,
+  nodejs,
+  fetchNpmDeps,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "glean";
+  version = "1.5.0";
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
+  ];
+
+  preBuild = ''
+    cd frontend
+    npm run build
+    cd ..
+  '';
+
+  meta = {
+    description = "An open-source note-taking app with lots of customization";
+    homepage = "https://github.com/rokuroo171/glean";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "glean";
+    maintainers = with lib.maintainers; [ rokuroo171 ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ sourceFromBuild ];
+  };
+})
