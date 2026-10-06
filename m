From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binmerge: init at 1.0.3
Date: Tue, 06 Oct 2026 02:13:50 +0000
Message-ID: <570709.patch.e3fe7c14f661@nixpkgs.nixlore.dev>
In-Reply-To: <570709@nixpkgs.nixlore.dev>
References: <570709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570709/commits/e3fe7c14f6618130c26f878623cb02f4c9cc10e7
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binmerge/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/bi/binmerge/package.nix

diff --git a/pkgs/by-name/bi/binmerge/package.nix b/pkgs/by-name/bi/binmerge/package.nix
new file mode 100644
index 000000000000..89eb52e259fa
--- /dev/null
+++ b/pkgs/by-name/bi/binmerge/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  python3,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "binmerge";
+  version = "1.0.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "putnam";
+    repo = "binmerge";
+    tag = finalAttrs.version;
+    hash = "sha256-83c7PUZvAplBy03z6BRP5kdruSk72yINMbYsM9wqzeI=";
+  };
+
+  buildInputs = [ python3 ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 binmerge -t $out/bin
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--license";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to merge multiple bin/cue tracks into one";
+    homepage = "https://github.com/putnam/binmerge";
+    changelog = "https://github.com/putnam/binmerge/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.all;
+    mainProgram = "binmerge";
+  };
+})
