From: "usertam" <code@usertam.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] poselib: init at 2.0.5
Date: Sat, 30 Aug 2025 17:04:11 +0000
Message-ID: <438672.patch.a667c6a86c07@nixpkgs.nixlore.dev>
In-Reply-To: <438672@nixpkgs.nixlore.dev>
References: <438672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438672/commits/a667c6a86c078a21e6d012e249e804f6a5a269ab
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poselib/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/po/poselib/package.nix

diff --git a/pkgs/by-name/po/poselib/package.nix b/pkgs/by-name/po/poselib/package.nix
new file mode 100644
index 000000000000..b4478e30e8de
--- /dev/null
+++ b/pkgs/by-name/po/poselib/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  cmake,
+  eigen,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (final: {
+  pname = "poselib";
+  version = "2.0.5";
+
+  src = fetchFromGitHub {
+    owner = "PoseLib";
+    repo = "PoseLib";
+    rev = "v${final.version}";
+    hash = "sha256-fARRKT2UoPuuk9FOOsBdrACwGiGXWg/mLV4R0QIjeak=";
+  };
+
+  buildInputs = [ eigen ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = with lib; {
+    description = "A collection of minimal solvers for camera pose estimation";
+    homepage = "https://github.com/PoseLib/PoseLib";
+    changelog = "https://github.com/PoseLib/PoseLib/releases/tag/v${final.version}";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ usertam ];
+  };
+})
