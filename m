From: "Edwin Hao" <22416373@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] remotecrab: init at 1.4.5
Date: Wed, 25 Nov 2026 11:26:16 +0000
Message-ID: <592997.patch.3de30bab2f17@nixpkgs.nixlore.dev>
In-Reply-To: <592997@nixpkgs.nixlore.dev>
References: <592997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592997/commits/3de30bab2f170788b69c31f8d8b59557153da692
X-GitHub-Login: edwin-hao-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remotecrab/package.nix | 51 ++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/re/remotecrab/package.nix

diff --git a/pkgs/by-name/re/remotecrab/package.nix b/pkgs/by-name/re/remotecrab/package.nix
new file mode 100644
index 000000000000..a3c7a6552b98
--- /dev/null
+++ b/pkgs/by-name/re/remotecrab/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "remotecrab";
+  version = "1.4.5";
+
+  src = fetchurl {
+    name = "RemoteCrab.dmg";
+    url = "https://vgoapp.com/downloads/RemoteCrab-${finalAttrs.version}.dmg";
+    hash = "sha256-lR0OH/164WJBUOt/phwVhEknGwaUfzkInh/JXAJO4Xc=";
+  };
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = "RemoteCrab.app";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/RemoteCrab.app"
+    cp -R . "$out/Applications/RemoteCrab.app"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Use an iPhone or iPad as the camera, microphone, trackpad and keyboard of a Mac";
+    longDescription = ''
+      Turns an iPhone or iPad into the camera, microphone, trackpad and keyboard of a
+      Mac over the local network, with no account and no cloud round trip. The Mac can
+      also serve itself to any browser tab with a link and a six digit code, so the
+      other side installs nothing. Local network use is free; remote access from
+      outside the network is a subscription.
+    '';
+    homepage = "https://vgoapp.com/remotecrab/";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = lib.platforms.darwin;
+    maintainers = [ ];
+  };
+})
