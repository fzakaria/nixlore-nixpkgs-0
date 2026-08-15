From: "yaaaarn" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiktok-sans: init at 4.000
Date: Sat, 15 Aug 2026 01:50:11 +0000
Message-ID: <552841.patch.fda9e5eb0d81@nixpkgs.nixlore.dev>
In-Reply-To: <552841@nixpkgs.nixlore.dev>
References: <552841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552841/commits/fda9e5eb0d81fc8a735a284e08e50c305ed20be7
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiktok-sans/package.nix | 72 +++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ti/tiktok-sans/package.nix

diff --git a/pkgs/by-name/ti/tiktok-sans/package.nix b/pkgs/by-name/ti/tiktok-sans/package.nix
new file mode 100644
index 000000000000..6a3f146165cc
--- /dev/null
+++ b/pkgs/by-name/ti/tiktok-sans/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  python3,
+  installFonts,
+}:
+
+let
+  pythonEnv =
+    (python3.override {
+      packageOverrides = self: super: {
+        fonttools = super.fonttools.overridePythonAttrs (old: {
+          propagatedBuildInputs = (old.propagatedBuildInputs or [ ]) ++ [ self.brotli ];
+        });
+      };
+    }).withPackages
+      (ps: [ ps.gftools ]);
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "tiktok-sans";
+  version = "4.000";
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "tiktok";
+    repo = "TikTokSans";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TT56I8G2yK6FEReNvpicwuanY25afvraIjydhbprA1c=";
+  };
+
+  nativeBuildInputs = [
+    pythonEnv
+    installFonts
+  ];
+
+  makeFlags = [ "build" ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "build.stamp: venv sources/config.yaml" "build.stamp: sources/config.yaml" \
+      --replace-fail ". venv/bin/activate; " "" \
+      --replace-fail "python3.10 " "python3 "
+  '';
+
+  # remove proprietary VTT-hinted font
+  postBuild = ''
+    rm -f sources/hinting/TikTok-VTT.ttf
+  '';
+
+  # skip default `make install`.
+  installPhase = ''
+    runHook preInstall
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://tiktok.com/font";
+    changelog = "https://github.com/tiktok/TikTokSans/releases/tag/v${finalAttrs.version}";
+    description = "A free and open-source font by TikTok";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ yarn ];
+  };
+})
