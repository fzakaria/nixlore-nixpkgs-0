From: "Myzel394" <myzel394.xyllian@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] there: init at 2.0.0
Date: Fri, 03 Apr 2026 14:45:23 +0000
Message-ID: <506318.patch.4b4965d74401@nixpkgs.nixlore.dev>
In-Reply-To: <506318@nixpkgs.nixlore.dev>
References: <506318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506318/commits/4b4965d74401401699de491ff6a3facb53b31eda
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/there/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/th/there/package.nix

diff --git a/pkgs/by-name/th/there/package.nix b/pkgs/by-name/th/there/package.nix
new file mode 100644
index 000000000000..b5e587fd310e
--- /dev/null
+++ b/pkgs/by-name/th/there/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "there";
+  version = "2.0.0";
+
+  src = fetchzip {
+    url = "https://github.com/dena-sohrabi/There/releases/download/v${finalAttrs.version}/There.zip";
+    hash = "sha256-p7AK9FfeycUgDfVk8HlKkjLBdOoTWAK/oGxlWSFykOc=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R There.app "$out/Applications/"
+
+    runHook postInstall
+  '';
+
+  dontBuild = true;
+  dontFixup = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Track timezones";
+    homepage = "https://there.pm";
+    changelog = "https://github.com/dena-sohrabi/There/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ myzel394 ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
