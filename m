From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] megacmd-bin: init at 2.4.0
Date: Tue, 18 Nov 2025 22:32:37 +0000
Message-ID: <463022.patch.61327ad37af7@nixpkgs.nixlore.dev>
In-Reply-To: <463022@nixpkgs.nixlore.dev>
References: <463022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463022/commits/61327ad37af703236353f54685f89a7ea215d96c
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megacmd-bin/package.nix | 75 +++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/me/megacmd-bin/package.nix

diff --git a/pkgs/by-name/me/megacmd-bin/package.nix b/pkgs/by-name/me/megacmd-bin/package.nix
new file mode 100644
index 000000000000..c95c06b6edfe
--- /dev/null
+++ b/pkgs/by-name/me/megacmd-bin/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  versionCheckHook,
+  dpkg,
+  gcc-unwrapped,
+  fuse,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "megacmd";
+  version = "2.4.0";
+
+  src =
+    let
+      base_url = "https://mega.nz/linux/repo/xUbuntu_25.10/";
+    in
+    {
+      x86_64-linux = fetchurl {
+        url = "${base_url}/amd64/megacmd_${version}-1.1_amd64.deb";
+        hash = "sha256-rcgjZHfWyCtC1JU6kdonVa2uRpXIBG6lp4XD+cKB9VE=";
+      };
+      aarch64-linux = fetchurl {
+        url = "${base_url}/arm64/megacmd_${version}-1.1_arm64.deb";
+        hash = "sha256-laNWyQpF3Xy40FLjeqY9RmUOR7ewHwlMUtGaEurJZdQ=";
+      };
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  sourceRoot = "megacmd";
+  unpackCmd = "dpkg -x $src ./${sourceRoot}";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+
+  buildInputs = [
+    gcc-unwrapped
+    fuse
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+
+    cp -r usr/{bin,share} $out/
+    cp -r opt/megacmd/lib $out/lib
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/mega-exec";
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "MEGA Command Line Interactive and Scriptable Application";
+    homepage = "https://mega.io/cmd";
+    license = with lib.licenses; [
+      bsd2
+      gpl3Only
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      lunik1
+      ulysseszhan
+    ];
+  };
+}
