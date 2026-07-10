From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auge: init at 1.9.0
Date: Fri, 10 Jul 2026 17:35:11 +0000
Message-ID: <540453.patch.0d624ebe41c6@nixpkgs.nixlore.dev>
In-Reply-To: <540453@nixpkgs.nixlore.dev>
References: <540453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540453/commits/0d624ebe41c6dcf9fff70d544b25ce382976f0a5
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auge/package.nix | 54 ++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/au/auge/package.nix

diff --git a/pkgs/by-name/au/auge/package.nix b/pkgs/by-name/au/auge/package.nix
new file mode 100644
index 000000000000..fdd1d1f07acc
--- /dev/null
+++ b/pkgs/by-name/au/auge/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "auge";
+  version = "1.9.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # Building from source requires swift 6.3.0 while nixpkgs only has 5.10.1
+  src = fetchurl {
+    url = "https://github.com/Arthur-Ficial/auge/releases/download/v${finalAttrs.version}/auge-${finalAttrs.version}-arm64-macos.tar.gz";
+    hash = "sha256-hL3kq1/hFo4rlq2nz4iaRLqoErLiF032ovqwl5Rwqso=";
+  };
+
+  sourceRoot = ".";
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp auge $out/bin/
+    chmod +x $out/bin/auge
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "On-device Apple Vision framework CLI";
+    homepage = "https://github.com/Arthur-Ficial/auge";
+    changelog = "https://github.com/Arthur-Ficial/auge/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    platforms = [ "aarch64-darwin" ];
+    mainProgram = "auge";
+    sourceProvenance = [
+      lib.sourceTypes.binaryNativeCode
+    ];
+  };
+})
