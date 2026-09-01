From: "rokuroo171" <mrakkakhairilazwar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glean: init at 1.5.0
Date: Tue, 01 Sep 2026 10:27:15 +0000
Message-ID: <558751.patch.e2e1d0a1c3df@nixpkgs.nixlore.dev>
In-Reply-To: <558751@nixpkgs.nixlore.dev>
References: <558751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558751/commits/e2e1d0a1c3df21d0a90c71395b42b55c0e7813b1
X-GitHub-Login: rokuroo171
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds glean note-taking app (v1.5.0) under pkgs/by-name/gl/glean.
Built from source using buildGoModule with frontend npm build.
---
 pkgs/by-name/gl/glean/package.nix | 52 +++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/gl/glean/package.nix

diff --git a/pkgs/by-name/gl/glean/package.nix b/pkgs/by-name/gl/glean/package.nix
new file mode 100644
index 000000000000..f09fc984c346
--- /dev/null
+++ b/pkgs/by-name/gl/glean/package.nix
@@ -0,0 +1,52 @@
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
+  __structuredAttrs = true;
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
+    description = "Open-source note-taking app with lots of customization";
+    homepage = "https://github.com/rokuroo171/glean";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "glean";
+    maintainers = with lib.maintainers; [ rokuroo171 ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
