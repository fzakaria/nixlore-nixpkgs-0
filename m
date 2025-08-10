From: "Victor Nascimento Bakke" <gipphe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jdenticon-cli: init at 3.3.0
Date: Sun, 10 Aug 2025 22:13:22 +0000
Message-ID: <432643.patch.c221fb1b3742@nixpkgs.nixlore.dev>
In-Reply-To: <432643@nixpkgs.nixlore.dev>
References: <432643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432643/commits/c221fb1b374267662034c647faf63b2ae5287976
X-GitHub-Login: Gipphe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jd/jdenticon-cli/package.nix | 52 +++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/jd/jdenticon-cli/package.nix

diff --git a/pkgs/by-name/jd/jdenticon-cli/package.nix b/pkgs/by-name/jd/jdenticon-cli/package.nix
new file mode 100644
index 000000000000..bc91523e6f6d
--- /dev/null
+++ b/pkgs/by-name/jd/jdenticon-cli/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs,
+  makeWrapper,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "jdenticon-cli";
+  version = "3.3.0";
+  src = fetchFromGitHub {
+    owner = "dmester";
+    repo = "jdenticon";
+    tag = finalAttrs.version;
+    hash = "sha256-uOPNsfEreC7F+Y0WWmudZSPnGxqarna0JPOwQyK6LiQ=";
+  };
+  npmDepsHash = "sha256-LXwvb088oHmA57EryfYtKi0L/9sB+yyUr/K/qGA1W9k=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D bin/jdenticon.js "$out/lib/jdenticon/bin/jdenticon.js"
+    install -D dist/jdenticon-node.js "$out/lib/jdenticon/dist/jdenticon-node.js"
+    install -d "$out/lib/jdenticon/node_modules"
+    cp -r node_modules/canvas-renderer  "$out/lib/jdenticon/node_modules"
+    makeWrapper "${lib.getExe nodejs}" "$out/bin/jdenticon" \
+      --add-flags "$out/lib/jdenticon/bin/jdenticon.js"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/dmester/jdenticon/releases/tag/${finalAttrs.version}";
+    description = "JavaScript library for generating highly recognizable identicons using HTML5 canvas or SVG.";
+    homepage = "https://jdenticon.com/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.gipphe ];
+    mainProgram = "jdenticon";
+  };
+})
