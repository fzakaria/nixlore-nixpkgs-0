From: "Leo" <levi@lovie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arris: init at 2.002
Date: Sat, 28 Nov 2026 13:54:58 +0000
Message-ID: <594577.patch.ebc7707aa65e@nixpkgs.nixlore.dev>
In-Reply-To: <594577@nixpkgs.nixlore.dev>
References: <594577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594577/commits/ebc7707aa65e7eccc7bb7547c97eebfb8f2e11c8
X-GitHub-Login: LeviLovie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arris/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ar/arris/package.nix

diff --git a/pkgs/by-name/ar/arris/package.nix b/pkgs/by-name/ar/arris/package.nix
new file mode 100644
index 000000000000..4e14d26443da
--- /dev/null
+++ b/pkgs/by-name/ar/arris/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "arris";
+  version = "2.002";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "https://github.com/huntrontrakkr/arris-type/releases/download/v${finalAttrs.version}/Arris-${finalAttrs.version}.zip";
+    hash = "sha256-cbUHRvHFdLcyrWirPvb6aIU1IJASrkTSA61CKXk94z8=";
+  };
+
+  nativeBuildInputs = [ installFonts ];
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  postInstall = ''
+    install -Dm644 OFL.txt "$out/share/licenses/arris/OFL.txt"
+    install -Dm644 OFL.txt "$webfont/share/licenses/arris/OFL.txt"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Typeface based on Dymaxion's Chamfer clock figures";
+    homepage = "https://github.com/huntrontrakkr/arris-type";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ levilovie ];
+    platforms = lib.platforms.all;
+  };
+})
