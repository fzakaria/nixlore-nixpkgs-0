From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] subrandr: init at 1.4.0
Date: Fri, 06 Nov 2026 18:14:29 +0000
Message-ID: <584113.patch.1cc71a459a13@nixpkgs.nixlore.dev>
In-Reply-To: <584113@nixpkgs.nixlore.dev>
References: <584113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584113/commits/1cc71a459a13ed1a7977ae622943f0e722a1c2c7
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subrandr/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/su/subrandr/package.nix

diff --git a/pkgs/by-name/su/subrandr/package.nix b/pkgs/by-name/su/subrandr/package.nix
new file mode 100644
index 000000000000..31ab00990b10
--- /dev/null
+++ b/pkgs/by-name/su/subrandr/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  fontconfig,
+  freetype,
+  harfbuzz,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "subrandr";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "afishhh";
+    repo = "subrandr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ji1QQT+z9uuhOddNwwZV/mEx93NcWWw+dmIrWYp8+7s=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-NTVgwPaK5URaG6rDWBnb9f06gHJeoq+d/k7k3Kae3o4=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    harfbuzz
+  ];
+
+  # xtask required to generate headers and pkgconfig file
+  buildPhase = ''
+    cargo xtask build --target "${stdenv.targetPlatform.rust.rustcTarget}"
+  '';
+
+  installPhase = ''
+    cargo xtask install --prefix "$out" --target "${stdenv.targetPlatform.rust.rustcTarget}"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/afishhh/subrandr";
+    description = "Library for rendering SRV3 and WebVTT captions";
+    platforms = lib.platforms.all;
+    license = lib.licenses.mpl20;
+    maintainers = [ lib.maintainers.artemist ];
+  };
+})
