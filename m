From: "ManUtopiK" <emmanuel.salomon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] webcamize: init at 2.0.2
Date: Fri, 28 Nov 2025 22:25:48 +0000
Message-ID: <466081.patch.710520bde815@nixpkgs.nixlore.dev>
In-Reply-To: <466081@nixpkgs.nixlore.dev>
References: <466081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466081/commits/710520bde8158f4154be9c4021f3fd1f34ffc365
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webcamize/package.nix | 52 +++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/we/webcamize/package.nix

diff --git a/pkgs/by-name/we/webcamize/package.nix b/pkgs/by-name/we/webcamize/package.nix
new file mode 100644
index 000000000000..7fafc12750dc
--- /dev/null
+++ b/pkgs/by-name/we/webcamize/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  ffmpeg,
+  libgphoto2,
+  kmod,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "webcamize";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "cowtoolz";
+    repo = "webcamize";
+    rev = "v${version}";
+    hash = "sha256-rmATEcAcngCHidMFXNocrhP06LKNLEb+9jfFMGL4AKU=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    ffmpeg
+    libgphoto2
+    kmod
+  ];
+
+  enableParallelBuilding = true;
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "Use (almost) any camera as a webcam on Linux";
+    longDescription = ''
+       Webcamize allows you to use basically any modern camera as a webcam on Linux—your DSLR,
+       mirrorless, camcorder, point-and-shoot, and even some smartphones/tablets. It also gets
+       many webcams that don't work out of the box on Linux up and running.
+     '';
+    homepage = "https://github.com/cowtoolz/webcamize";
+    changelog = "https://github.com/cowtoolz/webcamize/releases/tag/v${version}";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ManUtopiK ];
+    mainProgram = "webcamize";
+  };
+}
