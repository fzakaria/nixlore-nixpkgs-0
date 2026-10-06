From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wadptr: init at 3.8
Date: Tue, 06 Oct 2026 01:54:07 +0000
Message-ID: <570703.patch.683d2532ad2d@nixpkgs.nixlore.dev>
In-Reply-To: <570703@nixpkgs.nixlore.dev>
References: <570703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570703/commits/683d2532ad2d12d81989a22a7917d247f9330249
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wadptr/package.nix | 55 ++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/wa/wadptr/package.nix

diff --git a/pkgs/by-name/wa/wadptr/package.nix b/pkgs/by-name/wa/wadptr/package.nix
new file mode 100644
index 000000000000..cd6267b43ba2
--- /dev/null
+++ b/pkgs/by-name/wa/wadptr/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  deutex,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wadptr";
+  version = "3.8";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "fragglet";
+    repo = "wadptr";
+    tag = "wadptr-${finalAttrs.version}";
+    hash = "sha256-/ZbhTMqu/5DPALu/06kfdbQJTv5nu54dvZ7kPVbFtac=";
+  };
+
+  postPatch = ''
+    patchShebangs run_tests.sh
+  '';
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+  nativeCheckInputs = [ deutex ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "wadptr-(.*)"
+    ];
+  };
+
+  meta = {
+    description = "Tool for compressing Doom WAD files";
+    homepage = "https://soulsphere.org/projects/wadptr";
+    changelog = "https://github.com/fragglet/wadptr/releases/tag/wadptr-${finalAttrs.version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.unix;
+    mainProgram = "wadptr";
+  };
+})
