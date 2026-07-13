From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] sound-icons: init at 0.1
Date: Mon, 13 Jul 2026 17:57:33 +0000
Message-ID: <541549.patch.6712f54b9022@nixpkgs.nixlore.dev>
In-Reply-To: <541549@nixpkgs.nixlore.dev>
References: <541549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541549/commits/6712f54b9022b1c9b311334da86d05b70128bd04
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sound-icons/package.nix | 40 +++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/so/sound-icons/package.nix

diff --git a/pkgs/by-name/so/sound-icons/package.nix b/pkgs/by-name/so/sound-icons/package.nix
new file mode 100644
index 000000000000..9e43a45e4d78
--- /dev/null
+++ b/pkgs/by-name/so/sound-icons/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+
+  pname = "sound-icons";
+  version = "0.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://freebsoft.org/pub/projects/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-OC3aHRSgezElqLUIRpWqm6XLD/8C5aq2n9bH4jy89Nc=";
+  };
+
+  dontBuild = true;
+  dontConfigure = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/sounds/sound-icons
+    cp -r * $out/share/sounds/sound-icons
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Sound icons are a set of wave file used by eSpeak developed for Free(b)soft";
+    homepage = "https://freebsoft.org/index";
+    license = with lib.licenses; [
+      gpl2Only
+    ];
+    maintainers = with lib.maintainers; [ WiredMic ];
+  };
+})
