From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackage.glaxnimate: init at 0.5.80
Date: Wed, 17 Sep 2025 20:04:37 +0000
Message-ID: <443852.patch.179bdc02d698@nixpkgs.nixlore.dev>
In-Reply-To: <443852@nixpkgs.nixlore.dev>
References: <443852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443852/commits/179bdc02d69884781172e4921f7a560280e4bf02
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beta for the upcoming 0.6.0 version; see
<https://glaxnimate.org/news/releases/0.5.80/>.
---
 pkgs/kde/default.nix                 |  1 +
 pkgs/kde/misc/glaxnimate/default.nix | 63 ++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/kde/misc/glaxnimate/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index d10821d91da3..334d409e970d 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -71,6 +71,7 @@ let
         selenium-webdriver-at-spi = null; # Used for integration tests that we don't run, stub
 
         alpaka = self.callPackage ./misc/alpaka { };
+        glaxnimate = self.callPackage ./misc/glaxnimate { };
         kdiagram = self.callPackage ./misc/kdiagram { };
         kdevelop-pg-qt = self.callPackage ./misc/kdevelop-pg-qt { };
         kdsoap-ws-discovery-client = self.callPackage ./misc/kdsoap-ws-discovery-client { };
diff --git a/pkgs/kde/misc/glaxnimate/default.nix b/pkgs/kde/misc/glaxnimate/default.nix
new file mode 100644
index 000000000000..310d9d9d4185
--- /dev/null
+++ b/pkgs/kde/misc/glaxnimate/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  mkKdeDerivation,
+  fetchFromGitLab,
+  qttools,
+  potrace,
+  ffmpeg,
+  libarchive,
+  python3Packages,
+  testers,
+  glaxnimate,
+  xvfb-run,
+}:
+
+mkKdeDerivation rec {
+  pname = "glaxnimate";
+  version = "0.5.80";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "graphics";
+    repo = "glaxnimate";
+    tag = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-+4vvp9nxtpKUOojgQL9T5Eyv9eMCGGwmDAex91XPwyA=";
+  };
+
+  extraBuildInputs = [
+    qttools
+    potrace
+    ffmpeg
+    libarchive
+    # Has vendored `qt-color-widgets` and `pybind11`.
+  ];
+
+  qtWrapperArgs = [
+    "--prefix PYTHONPATH : ${
+      python3Packages.makePythonPath [
+        python3Packages.pillow
+        python3Packages.lottie
+      ]
+    }"
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = glaxnimate;
+    command = "${lib.getExe xvfb-run} glaxnimate --version";
+  };
+
+  meta = {
+    homepage = "https://glaxnimate.org/";
+    license = with lib.licenses; [
+      bsd2
+      cc-by-sa-40
+      cc0
+      gpl2Plus
+      gpl3Plus
+      unicodeTOU
+    ];
+    maintainers = [ lib.maintainers.tobiasBora ];
+    mainProgram = "glaxnimate";
+  };
+}
