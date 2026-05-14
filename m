From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] birdnet-analyzer: init at 2.4.0
Date: Thu, 14 May 2026 16:33:20 +0000
Message-ID: <520144.patch.bbb8975cf189@nixpkgs.nixlore.dev>
In-Reply-To: <520144@nixpkgs.nixlore.dev>
References: <520144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520144/commits/bbb8975cf1894ad73dac88b3482bafae84cf1c4d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/birdnet-analyzer/package.nix | 55 ++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/bi/birdnet-analyzer/package.nix

diff --git a/pkgs/by-name/bi/birdnet-analyzer/package.nix b/pkgs/by-name/bi/birdnet-analyzer/package.nix
new file mode 100644
index 000000000000..0fb00e63c6c9
--- /dev/null
+++ b/pkgs/by-name/bi/birdnet-analyzer/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "birdnet-analyzer";
+  version = "2.4.0-unstable-2026-06-12";
+
+  # Using an unstable version because an older version was touching the
+  # RO nix store
+  src = fetchFromGitHub {
+    owner = "birdnet-team";
+    repo = "BirdNET-Analyzer";
+    rev = "80d30e60a36d809c5bc6b9e0ba830317125e8c71";
+    hash = "sha256-ucU2BU7knO6qzrjek/a2Qo8pqk/jiMpa7/KO0iuU7dY=";
+  };
+
+  pyproject = true;
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  # GUI doesn't work as they have not migrated to the new Gradio
+  dependencies = with python3Packages; [
+    librosa
+    resampy
+    tensorflow
+    pyarrow
+    tqdm
+    pandas
+    matplotlib
+    birdnet
+  ];
+
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
+
+  meta = {
+    homepage = "https://birdnet.cornell.edu/birdnet";
+    donationPage = "https://birdnet.cornell.edu/donate";
+    downloadPage = "https://github.com/birdnet-team/BirdNET-Analyzer/releases";
+    mainProgram = "birdnet-analyzer";
+    license = [
+      lib.licenses.mit
+    ];
+    maintainers = [
+      lib.maintainers.RossSmyth
+    ];
+  };
+
+})
