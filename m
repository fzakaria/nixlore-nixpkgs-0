From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audioreach-topology: init at 1.0.6
Date: Tue, 01 Dec 2026 12:04:42 +0000
Message-ID: <596080.patch.0a515ec08d9f@nixpkgs.nixlore.dev>
In-Reply-To: <596080@nixpkgs.nixlore.dev>
References: <596080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596080/commits/0a515ec08d9feaac606d40c234a9c3c255c1018a
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../au/audioreach-topology/package.nix        | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/au/audioreach-topology/package.nix

diff --git a/pkgs/by-name/au/audioreach-topology/package.nix b/pkgs/by-name/au/audioreach-topology/package.nix
new file mode 100644
index 000000000000..1e1af15e2817
--- /dev/null
+++ b/pkgs/by-name/au/audioreach-topology/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  alsa-utils,
+  cmake,
+  gitUpdater,
+  gnum4,
+  python3,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "audioreach-topology";
+  version = "1.0.6";
+
+  src = fetchFromGitHub {
+    owner = "linux-msm";
+    repo = "audioreach-topology";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hnbc89qgxq8Gcgvu8PMz6f1PiClc94rC96LGqKyxdPk=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    alsa-utils
+    cmake
+    gnum4
+    python3
+  ];
+
+  env.FW_LOCATION = "${placeholder "out"}/lib/firmware";
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "AudioReach topology files for Qualcomm platforms";
+    homepage = "https://github.com/linux-msm/audioreach-topology";
+    changelog = "https://github.com/linux-msm/audioreach-topology/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ dmfrpro ];
+    platforms = lib.platforms.linux;
+  };
+})
