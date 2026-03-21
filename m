From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] critiq: init at 1.12.6
Date: Sat, 21 Mar 2026 01:09:03 +0000
Message-ID: <501812.patch.44276b8b4feb@nixpkgs.nixlore.dev>
In-Reply-To: <501812@nixpkgs.nixlore.dev>
References: <501812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501812/commits/44276b8b4feb9ea9a18fc0dae51261b430b0537c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/critiq/package.nix | 107 +++++++++++++++++++++++++++++
 1 file changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/cr/critiq/package.nix

diff --git a/pkgs/by-name/cr/critiq/package.nix b/pkgs/by-name/cr/critiq/package.nix
new file mode 100644
index 000000000000..fac7c362cfcb
--- /dev/null
+++ b/pkgs/by-name/cr/critiq/package.nix
@@ -0,0 +1,107 @@
+{
+  alsa-lib,
+  autoPatchelfHook,
+  cups,
+  dpkg,
+  fetchurl,
+  gtk3,
+  lib,
+  libgbm,
+  libsecret,
+  makeBinaryWrapper,
+  musl,
+  nss,
+  stdenvNoCC,
+  undmg,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "critiq";
+  version = "1.12.6";
+
+  src = fetchurl (
+    finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}")
+  );
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ]
+  ++ (
+    if stdenvNoCC.hostPlatform.isLinux then
+      [
+        autoPatchelfHook
+        dpkg
+      ]
+    else
+      [ undmg ]
+  );
+
+  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    alsa-lib
+    cups
+    gtk3
+    libgbm
+    libsecret
+    musl
+    nss
+  ];
+
+  sourceRoot = lib.optionalString stdenvNoCC.hostPlatform.isDarwin "Critiq.app";
+
+  unpackPhase = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
+    runHook preUnpack
+
+    dpkg-deb --extract $src $out
+
+    runHook postUnpack
+  '';
+
+  postInstall = ''
+    mkdir --parents $out/bin
+  ''
+  + lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
+    mv $out/usr/share $out
+    rmdir $out/usr
+    makeWrapper $out/opt/Critiq/critiq $out/bin/critiq \
+      --prefix PATH : $PATH
+  ''
+  + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
+    mkdir -p "$out"/Applications
+    cp -r . "$out"/Applications/Critiq.app
+    makeWrapper "$out"/Applications/Critiq.app/Contents/MacOS/Critiq "$out"/bin/critiq
+  '';
+
+  passthru.sources =
+    let
+      baseUrl = "https://downloads.getcritiq.dev/releases/v${finalAttrs.version}";
+    in
+    {
+      aarch64-darwin = {
+        url = "${baseUrl}/Critiq_${finalAttrs.version}_arm64.dmg";
+        hash = "sha256-CGAWKui/Rq09suX+ykHdawJJD9/106FF4JThuwiLRnk=";
+      };
+      x86_64-linux = {
+        url = "${baseUrl}/Critiq.deb";
+        hash = "sha256-5WC1EikwXAg9G2+pDJsq7JzEUWFPc+kaht0fBSjmhq0=";
+      };
+    };
+
+  meta = {
+    description = "Native Git client for code review";
+    longDescription = ''
+      Compare branches, review PRs with inline comments, trace history
+      with blame, full language support and symbol indexing all in one
+      native workspace.
+    '';
+    homepage = "https://getcritiq.dev";
+    license = lib.licenses.unfree;
+    mainProgram = "critiq";
+    maintainers = with lib.maintainers; [ yiyu ];
+    platforms = lib.attrNames finalAttrs.passthru.sources;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
