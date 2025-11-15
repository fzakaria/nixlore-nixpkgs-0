From: "Uriel" <imurx@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webcamize: init at 2.0.1
Date: Sat, 15 Nov 2025 19:56:05 +0000
Message-ID: <462028.patch.77b23f012c44@nixpkgs.nixlore.dev>
In-Reply-To: <462028@nixpkgs.nixlore.dev>
References: <462028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462028/commits/77b23f012c443e4bf25cd32c0cc2a399b07171aa
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webcamize/package.nix | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/we/webcamize/package.nix

diff --git a/pkgs/by-name/we/webcamize/package.nix b/pkgs/by-name/we/webcamize/package.nix
new file mode 100644
index 000000000000..8d6696014af9
--- /dev/null
+++ b/pkgs/by-name/we/webcamize/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  ffmpeg,
+  libgphoto2,
+  kmod,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "webcamize";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "cowtoolz";
+    repo = "webcamize";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rmATEcAcngCHidMFXNocrhP06LKNLEb+9jfFMGL4AKU=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    ffmpeg
+    libgphoto2
+    kmod
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -Dm755 -t $out/bin bin/webcamize
+  '';
+
+  meta = {
+    description = "Use (almost) any camera as a webcam";
+    homepage = "https://github.com/cowtoolz/webcamize";
+    changelog = "https://github.com/cowtoolz/webcamize/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ imurx ];
+    mainProgram = "webcamize";
+  };
+})
