From: "aiwao" <233898056+aiwao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] css-variables-language-server: init at 2.8.4
Date: Thu, 23 Apr 2026 01:50:59 +0000
Message-ID: <512618.patch.397f59e7d076@nixpkgs.nixlore.dev>
In-Reply-To: <512618@nixpkgs.nixlore.dev>
References: <512618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512618/commits/397f59e7d076e228e72451417c56ee4cc42138bd
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../css-variables-language-server/package.nix | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/cs/css-variables-language-server/package.nix

diff --git a/pkgs/by-name/cs/css-variables-language-server/package.nix b/pkgs/by-name/cs/css-variables-language-server/package.nix
new file mode 100644
index 000000000000..681b1ee3dfae
--- /dev/null
+++ b/pkgs/by-name/cs/css-variables-language-server/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  libsecret,
+  nodejs,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "css-variables-language-server";
+  version = "2.8.4";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vunguyentuan";
+    repo = "vscode-css-variables";
+    tag = "css-variables-language-server@${finalAttrs.version}";
+    hash = "sha256-NdacBF8sUOij6k4AkMim93LrBJi8JL43q/N8GryTXHA=";
+  };
+
+  npmDepsHash = "sha256-cgX/M05UGsx87QO/Ge0VCD2hQ9MkfJarJVNCj/IcnM0=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libsecret
+  ];
+
+  preBuild = ''
+    patchShebangs .
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib $out/bin
+    cp -r node_modules $out/lib
+    cp -r packages $out/lib
+
+    makeWrapper ${nodejs}/bin/node $out/bin/index.js --add-flags "$out/lib/packages/css-variables-language-server/dist/index.js"
+
+    mv $out/bin/index.js $out/bin/css-variables-language-server
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "CSS Variables Language Server in node";
+    changelog = "https://github.com/vunguyentuan/vscode-css-variables/releases/tag/css-variables-language-server@${finalAttrs.version}";
+    homepage = "https://github.com/vunguyentuan/vscode-css-variables";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aiwao ];
+    mainProgram = "css-variables-language-server";
+  };
+})
