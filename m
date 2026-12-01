From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bowel: init at 0.5.0
Date: Tue, 01 Dec 2026 01:14:56 +0000
Message-ID: <595896.patch.454d76e168be@nixpkgs.nixlore.dev>
In-Reply-To: <595896@nixpkgs.nixlore.dev>
References: <595896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595896/commits/454d76e168beaaad344c6b57ec152de06fb5d767
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bowel/package.nix | 98 +++++++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/bo/bowel/package.nix

diff --git a/pkgs/by-name/bo/bowel/package.nix b/pkgs/by-name/bo/bowel/package.nix
new file mode 100644
index 000000000000..4807fe00cba3
--- /dev/null
+++ b/pkgs/by-name/bo/bowel/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  mihomo,
+  gtk4,
+  glib,
+  vulkan-loader,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "bowel";
+  version = "0.5.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "21stware";
+    repo = "bowel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LVm8eA/GeUyXVtSPxgesCklmb0Lw10ckweRPvyJiwMs=";
+  };
+
+  vendorHash = "sha256-AQYnfzUQOa/V/xV+TdSNi0Oa5znGTnMRRkKMi7Bimnk=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildPhase = ''
+    runHook preBuild
+    go tool mygo build -platform linux/$GOARCH .
+    runHook postBuild
+  '';
+
+  # Kept out of bin/, MyGo uses its executable name as window class
+  # and app id, which makeWrapper would change to .bowel-wrapped
+  installPhase = ''
+    runHook preInstall
+
+    stage=build/linux-$GOARCH
+    install -Dm755 "$stage/bowel" $out/libexec/bowel
+    cp -r "$stage/fonts" $out/libexec/fonts
+
+    install -Dm644 "$stage/bowel-256x256.png" $out/share/icons/hicolor/256x256/apps/bowel.png
+    install -Dm644 "$stage/bowel-512x512.png" $out/share/icons/hicolor/512x512/apps/bowel.png
+    install -Dm644 "$stage/bowel.desktop" $out/share/applications/bowel.desktop
+
+    install -Dm644 LICENSE PACKAGING-EXCEPTION.md -t $out/share/licenses/bowel
+    install -Dm644 "$stage/fonts/"*License.txt -t $out/share/licenses/bowel
+    install -Dm644 assets/flags/LICENSE.md $out/share/licenses/bowel/flags-LICENSE.md
+
+    runHook postInstall
+  '';
+
+  # MOHO_CORE: use system mihomo instead of the bundled core
+  # APPIMAGE: keep the autostart entry a bare command, not a /nix/store path
+  postFixup = ''
+    makeWrapper $out/libexec/bowel $out/bin/bowel \
+      --set MOHO_CORE "${mihomo}/bin/mihomo" \
+      --set APPIMAGE "bowel" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          gtk4
+          glib
+          vulkan-loader
+        ]
+      }"
+  '';
+
+  # Tests need network access
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cross-platform mihomo proxy client";
+    homepage = "https://bowel.dev";
+    downloadPage = "https://github.com/21stware/bowel";
+    changelog = "https://github.com/21stware/bowel/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = with lib.licenses; [
+      (mkLicense {
+        shortName = "polyformNoncommercial1_0_0";
+        fullName = "PolyForm Noncommercial License 1.0.0 with bowel Packaging Exception";
+        url = "https://github.com/21stware/bowel/blob/${finalAttrs.src.tag}/PACKAGING-EXCEPTION.md";
+        free = false;
+        redistributable = true;
+      })
+      mit # flag icons from circle-flags by HatScripts
+      ofl # bundled fonts: Raise Sans, Jost, IBM Plex Mono
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "bowel";
+    maintainers = with lib.maintainers; [ zendo ];
+  };
+})
