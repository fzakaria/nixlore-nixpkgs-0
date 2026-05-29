From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scdaemon-udev-rules-debian: init at 0-unstable-2026-05-17
Date: Fri, 29 May 2026 08:37:25 +0000
Message-ID: <525479.patch.9a4dd05bb9d0@nixpkgs.nixlore.dev>
In-Reply-To: <525479@nixpkgs.nixlore.dev>
References: <525479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525479/commits/9a4dd05bb9d04bba8925f500c9dc5f25bf2f1792
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sc/scdaemon-udev-rules-debian/package.nix | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/sc/scdaemon-udev-rules-debian/package.nix

diff --git a/pkgs/by-name/sc/scdaemon-udev-rules-debian/package.nix b/pkgs/by-name/sc/scdaemon-udev-rules-debian/package.nix
new file mode 100644
index 000000000000..2ed4bebb4b39
--- /dev/null
+++ b/pkgs/by-name/sc/scdaemon-udev-rules-debian/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "scdaemon-udev-rules-debian";
+  version = "2.4.9-4";
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "debian";
+    repo = "gnupg2";
+    tag = "debian/${finalAttrs.version}";
+    hash = "sha256-3xeEoQLBTmwgJQkYYAM6Ctx9TAq+YTTXlANUl/zOM0k=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  preferLocalBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/udev/rules.d
+    cp debian/scdaemon.udev $out/lib/udev/rules.d/60-scdaemon.rules
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "udev rules for scdaemon as packaged by Debian";
+    homepage = "https://salsa.debian.org/debian/gnupg2";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    platforms = lib.platforms.all;
+  };
+})
