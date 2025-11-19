From: "penzboti" <penzboti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] geforce-infinity: init at 1.2.0
Date: Wed, 19 Nov 2025 08:53:44 +0000
Message-ID: <463130.patch.b5dd362452a0@nixpkgs.nixlore.dev>
In-Reply-To: <463130@nixpkgs.nixlore.dev>
References: <463130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463130/commits/b5dd362452a0bebf4711a78e48aaa821832ce3b1
X-GitHub-Login: penzboti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geforce-infinity/package.nix | 69 ++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/ge/geforce-infinity/package.nix

diff --git a/pkgs/by-name/ge/geforce-infinity/package.nix b/pkgs/by-name/ge/geforce-infinity/package.nix
new file mode 100644
index 000000000000..97c128994aed
--- /dev/null
+++ b/pkgs/by-name/ge/geforce-infinity/package.nix
@@ -0,0 +1,69 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  makeWrapper,
+  yarnConfigHook,
+  yarnBuildHook,
+  yarnInstallHook,
+  makeDesktopItem,
+  nodejs,
+  bun,
+  electron,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "geforce-infinity";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "AstralVixen";
+    repo = "GeForce-Infinity";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha1-ykUer2I43+GhKCWI8PlvJkE2KmU=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-TQjRwRc2TKqcBVCygJx43+pejKOjTZBfa0Lfz9kZ0Wk=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    makeWrapper
+
+    nodejs
+    bun
+  ];
+
+  desktopEntry = makeDesktopItem {
+    name = "geforce-infinity";
+    desktopName = "Geforce Infinity";
+    exec = "geforce-infinity";
+    icon = "geforce-infinity";
+  };
+
+  postInstall = ''
+    cp -r dist $out/dist
+
+    mkdir -p $out/share/{applications,icons}
+    # copyDesktopItem didn't do its job
+    cp "$desktopEntry/share/applications/geforce-infinity.desktop" $out/share/applications
+    cp "$out/dist/assets/resources/infinitylogo.png" "$out/share/icons/geforce-infinity.png"
+
+    mv $out/lib/node_modules/${finalAttrs.pname}/node_modules $out
+    rm -rf $out/lib
+
+    makeWrapper ${electron}/bin/electron $out/bin/${finalAttrs.pname} \
+      --add-flags $out/dist/electron/main.js
+  '';
+
+  meta = {
+    description = "A next-gen application designed to enhance the GeForce NOW experience.";
+    homepage = "https://geforce-infinity.xyz/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ penzboti ];
+  };
+})
