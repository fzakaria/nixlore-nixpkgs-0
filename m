From: "LinuxWhatA" <5351697+linuxwhata@user.noreply.gitee.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-applet-netspeed-widget: init at 3.1
Date: Mon, 31 Aug 2026 02:15:23 +0000
Message-ID: <558217.patch.b918950307d6@nixpkgs.nixlore.dev>
In-Reply-To: <558217@nixpkgs.nixlore.dev>
References: <558217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558217/commits/b918950307d6a066a8d928d9d919b5280fc78ad5
X-GitHub-Login: LinuxWhatA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plasma-applet-netspeed-widget/package.nix | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasma-applet-netspeed-widget/package.nix

diff --git a/pkgs/by-name/pl/plasma-applet-netspeed-widget/package.nix b/pkgs/by-name/pl/plasma-applet-netspeed-widget/package.nix
new file mode 100644
index 000000000000..afd04b78687c
--- /dev/null
+++ b/pkgs/by-name/pl/plasma-applet-netspeed-widget/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "plasma-applet-netspeed-widget";
+  version = "3.1";
+
+  src = fetchFromGitHub {
+    owner = "dfaust";
+    repo = "plasma-applet-netspeed-widget";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lP2wenbrghMwrRl13trTidZDz+PllyQXQT3n9n3hzrg=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/plasma/plasmoids
+    cp -r package $out/share/plasma/plasmoids/org.kde.netspeedWidget
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    changelog = "https://github.com/dfaust/plasma-applet-netspeed-widget/blob/${finalAttrs.src.tag}/ChangeLog";
+    description = "Plasma 5 and 6 widget that displays the currently used network bandwidth";
+    homepage = "https://github.com/dfaust/plasma-applet-netspeed-widget";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.linuxwhata ];
+    platforms = lib.platforms.linux;
+  };
+})
