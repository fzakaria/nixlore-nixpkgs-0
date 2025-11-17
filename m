From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windows95: init at 4.0.0
Date: Mon, 17 Nov 2025 11:21:14 +0000
Message-ID: <462549.patch.d70cc96df8c3@nixpkgs.nixlore.dev>
In-Reply-To: <462549@nixpkgs.nixlore.dev>
References: <462549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462549/commits/d70cc96df8c3f82bf50b27cdb5c08544000f59be
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windows95/package.nix | 54 +++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/wi/windows95/package.nix

diff --git a/pkgs/by-name/wi/windows95/package.nix b/pkgs/by-name/wi/windows95/package.nix
new file mode 100644
index 000000000000..1b6cd71a035c
--- /dev/null
+++ b/pkgs/by-name/wi/windows95/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  alsa-lib,
+  autoPatchelfHook,
+  dpkg,
+  expat,
+  libgbm,
+  nss,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "windows95";
+  version = "4.0.0";
+
+  # Unable to build the application from sources
+  src = fetchurl {
+    url = "https://github.com/felixrieseberg/windows95/releases/download/v${finalAttrs.version}/windows95_4.0.0_amd64.deb";
+    hash = "sha256-mbAWX2UneJIz6b0xJpBZW/qjLgtWYO7ZIyLiTO1Ib4M=";
+  };
+
+  nativeBuildInputs = [
+    alsa-lib
+    autoPatchelfHook
+    dpkg
+    expat
+    libgbm
+    nss
+    wrapGAppsHook3
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r usr/. $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Windows 95 in Electron. Runs on macOS, Linux, and Windows";
+    homepage = "https://github.com/felixrieseberg/windows95";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "windows95";
+    platforms = lib.platforms.all;
+  };
+})
