From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sasl-xoauth2: init at 0.27
Date: Sun, 10 Aug 2025 17:48:18 +0000
Message-ID: <432579.patch.4bf1d7340cda@nixpkgs.nixlore.dev>
In-Reply-To: <432579@nixpkgs.nixlore.dev>
References: <432579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432579/commits/4bf1d7340cda7947b5989608e2d02dcae954e9a5
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sasl-xoauth2/package.nix | 74 ++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/sa/sasl-xoauth2/package.nix

diff --git a/pkgs/by-name/sa/sasl-xoauth2/package.nix b/pkgs/by-name/sa/sasl-xoauth2/package.nix
new file mode 100644
index 000000000000..05f2b61e544a
--- /dev/null
+++ b/pkgs/by-name/sa/sasl-xoauth2/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  curl,
+  cyrus_sasl,
+  gitUpdater,
+  jsoncpp,
+  makeWrapper,
+  pandoc,
+  pkg-config,
+  python3,
+}:
+
+let
+  pythonEnv = python3.withPackages (
+    ps: with ps; [
+      argparse-manpage
+      msal
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sasl-xoauth2";
+  version = "0.27";
+
+  src = fetchFromGitHub {
+    owner = "tarickb";
+    repo = "sasl-xoauth2";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-GUdt39DNtYZl4qsnhnWufXOgu5Mg1+HCJap8IfFyldk=";
+  };
+
+  # Let sasl-xoauth2 find configuration files in /etc
+  postPatch = ''
+    substituteInPlace src/CMakeLists.txt scripts/sasl-xoauth2-tool.in \
+      --replace-fail "\''${CMAKE_INSTALL_FULL_SYSCONFDIR}" '/etc'
+
+    substituteInPlace scripts/sasl-xoauth2-tool.in \
+      --replace-fail '#!/usr/bin/python3' '#!${lib.getExe python3}'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    curl
+    makeWrapper
+    pandoc
+    pkg-config
+  ];
+
+  buildInputs = [
+    cyrus_sasl
+    jsoncpp
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \
+      --prefix PATH : "${pythonEnv}/bin" \
+      --set PYTHONPATH "$out/share/:${pythonEnv}/${python3.sitePackages}"
+  '';
+
+  passthru.updateScript = gitUpdater { rev-prefix = "release-"; };
+
+  meta = {
+    homepage = "https://github.com/tarickb/sasl-xoauth2";
+    changelog = "https://github.com/tarickb/sasl-xoauth2/blob/${finalAttrs.src.tag}/ChangeLog";
+    description = "SASL plugin for XOAUTH2";
+    platforms = lib.platforms.linux;
+    mainProgram = "sasl-xoauth2-tool";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ codgician ];
+  };
+})
