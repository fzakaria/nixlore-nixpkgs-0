From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liteparse: init at 1.2.0
Date: Tue, 24 Mar 2026 22:00:25 +0000
Message-ID: <503172.patch.ffe209c20b13@nixpkgs.nixlore.dev>
In-Reply-To: <503172@nixpkgs.nixlore.dev>
References: <503172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503172/commits/ffe209c20b131499796c6fb7dfbb93a3df202d0b
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liteparse/package.nix | 50 +++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/li/liteparse/package.nix

diff --git a/pkgs/by-name/li/liteparse/package.nix b/pkgs/by-name/li/liteparse/package.nix
new file mode 100644
index 000000000000..6216a9c8200c
--- /dev/null
+++ b/pkgs/by-name/li/liteparse/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  makeBinaryWrapper,
+  nix-update-script,
+  versionCheckHook,
+  tesseract,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "liteparse";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "run-llama";
+    repo = "liteparse";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6oG/ajH1roGkzRYAtAuJDniKwpBYF92NL1erYwQ4XPc=";
+  };
+
+  npmDepsHash = "sha256-lgqrXGbFuHbwQMXPbhHFdOabfPdVhghmg5v+aE4Og2k=";
+  npmBuildScript = "build";
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/lit \
+      --set TESSDATA_PREFIX "${tesseract}/share/tessdata"
+  '';
+
+  # https://github.com/run-llama/liteparse/blob/270d558441fefdc4a53da258c5ee0cf9d5881286/package-lock.json#L3
+  # lock file needs to be updated
+  #  nativeInstallCheckInputs = [
+  #    versionCheckHook
+  #  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast and lightweight document parser by LlamaIndex";
+    homepage = "https://github.com/run-llama/liteparse";
+    changelog = "https://github.com/run-llama/liteparse/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ daspk04 ];
+    platforms = lib.platforms.all;
+    mainProgram = "lit";
+  };
+})
