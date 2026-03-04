From: "Renna Z." <is@renna.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] launchnext: init at 2.3.0
Date: Wed, 04 Mar 2026 19:05:01 +0000
Message-ID: <496651.patch.7fd7be964e35@nixpkgs.nixlore.dev>
In-Reply-To: <496651@nixpkgs.nixlore.dev>
References: <496651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496651/commits/7fd7be964e35a543ed2d1148f3db68c9a33f8a7e
X-GitHub-Login: Renna42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/launchnext/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/la/launchnext/package.nix

diff --git a/pkgs/by-name/la/launchnext/package.nix b/pkgs/by-name/la/launchnext/package.nix
new file mode 100644
index 000000000000..828825b14e77
--- /dev/null
+++ b/pkgs/by-name/la/launchnext/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "launchnext";
+  version = "2.3.0";
+
+  src = fetchzip {
+    url = "https://github.com/RoversX/LaunchNext/releases/download/${finalAttrs.version}/LaunchNext${finalAttrs.version}.zip";
+    hash = "sha256-gdfSkBWLXd1N17ruVlRs77q3VMX2nfmAYitPOVnDe3k=";
+    stripRoot = false;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  doInstallCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -R LaunchNext.app $out/Applications/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Bring Launchpad back in MacOS26+, highly customizable, powerful, free";
+    homepage = "https://closex.org/launchnext/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      Renna42
+    ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
