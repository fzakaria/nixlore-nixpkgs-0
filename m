From: "lillian0x" <183957662+lillian0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asebi: init at 1.011
Date: Tue, 03 Nov 2026 09:45:03 +0000
Message-ID: <582610.patch.f118c278c10b@nixpkgs.nixlore.dev>
In-Reply-To: <582610@nixpkgs.nixlore.dev>
References: <582610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582610/commits/f118c278c10bf2ad3d84a186b8214c583134f5ba
X-GitHub-Login: lillian0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asebi Mincho is a Japanese Mincho typeface derived from IPAmj Mincho,
Sammin and Otagi, licensed under the IPA Font License v1.0.

https://metasta.github.io/asebi/

Assisted-by: Claude Sonnet 5.5
---
 pkgs/by-name/as/asebi/package.nix | 39 +++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/as/asebi/package.nix

diff --git a/pkgs/by-name/as/asebi/package.nix b/pkgs/by-name/as/asebi/package.nix
new file mode 100644
index 000000000000..8f123becf310
--- /dev/null
+++ b/pkgs/by-name/as/asebi/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "asebi";
+  version = "1.011";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://ss1.xrea.com/metasta.s602.xrea.com/asebimin.zip";
+    hash = "sha256-FGbG9X18X4FUj++uVNTOO/KppbvWfM+BuPIJHAMzXSI=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    find . -type f -name "*.otf" -exec install -Dm444 -t $out/share/fonts/opentype {} +
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Japanese Mincho typeface derived from IPAmj Mincho, Sammin and Otagi";
+    homepage = "https://github.com/metasta/asebi";
+    downloadPage = "https://metasta.github.io/asebi/";
+    changelog = "https://github.com/metasta/asebi/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.ipa;
+    maintainers = with lib.maintainers; [ lillian0x ];
+    platforms = lib.platforms.all;
+  };
+})
