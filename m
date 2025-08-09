From: "XBagon" <xbagon@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] huenicorn: init at 1.0.11
Date: Sat, 09 Aug 2025 00:04:01 +0000
Message-ID: <432136.patch.934f49dc19be@nixpkgs.nixlore.dev>
In-Reply-To: <432136@nixpkgs.nixlore.dev>
References: <432136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432136/commits/934f49dc19be78ba5b623a6763df3f664b54f0fe
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/huenicorn/package.nix | 83 +++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/hu/huenicorn/package.nix

diff --git a/pkgs/by-name/hu/huenicorn/package.nix b/pkgs/by-name/hu/huenicorn/package.nix
new file mode 100644
index 000000000000..bf9dea38e65e
--- /dev/null
+++ b/pkgs/by-name/hu/huenicorn/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  opencv,
+  curl,
+  mbedtls,
+  glm,
+  nlohmann_json,
+  crow,
+  glib,
+  pipewire,
+  libsysprof-capture,
+  pcre2,
+  util-linux,
+  libselinux,
+  libsepol,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "huenicorn";
+  version = "1.0.11";
+
+  src = fetchFromGitLab {
+    owner = "openjowelsofts";
+    repo = "huenicorn";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OoAc1TtJT9BzoPHzTEtDEsLcaSS/nIf5WJDz7BA+d0k=";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.com/openjowelsofts/huenicorn/-/commit/5d5a8c72dfb3e2986aac685acade30f8367e2a0f.patch";
+      sha256 = "sha256-IPKHLh5F5A5nAYzA2ZsnF9OELsBSfeIM/UxcOcs+kME=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    opencv
+    curl
+    mbedtls
+    glm
+    nlohmann_json
+    crow
+    glib
+    pipewire
+
+    # builds without these, but cmake complains
+    libsysprof-capture
+    pcre2
+    util-linux
+    libselinux
+    libsepol
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D huenicorn --target-directory=$out/bin
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Linux Ambilight driver for Philips Hue™ devices";
+    homepage = "https://gitlab.com/openjowelsofts/huenicorn";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ XBagon ];
+    mainProgram = "huenicorn";
+    platforms = lib.platforms.all;
+  };
+})
