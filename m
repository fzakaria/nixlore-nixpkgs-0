From: "Valentin Boettcher" <hiro@protagon.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grasp-backend: init at 1.0.1
Date: Sun, 25 Jan 2026 20:07:12 +0000
Message-ID: <483745.patch.a33269e6616d@nixpkgs.nixlore.dev>
In-Reply-To: <483745@nixpkgs.nixlore.dev>
References: <483745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483745/commits/a33269e6616d9d88be56d79a9403737829d9a53f
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 pkgs/by-name/gr/grasp-backend/package.nix | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/gr/grasp-backend/package.nix

diff --git a/pkgs/by-name/gr/grasp-backend/package.nix b/pkgs/by-name/gr/grasp-backend/package.nix
new file mode 100644
index 000000000000..a77bf53a999d
--- /dev/null
+++ b/pkgs/by-name/gr/grasp-backend/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "grasp-backend";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "karlicoss";
+    repo = "grasp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4eHY58ulvLGkKHfEishRlWPI52juxWP2zzUDwRmTM/k=";
+  };
+
+  build-system = with python3Packages; [
+    hatch-vcs
+    hatchling
+  ];
+
+  pythonImportsCheck = [ "grasp_backend" ];
+
+  # Tests do not seem possible to run with pytest:
+  # RuntimeError: ("Couldn't determine path for ", PosixPath('/build/source/tests/webdriver_utils.py'))
+  doCheck = false;
+
+  meta = {
+    description = "Backend for grasp browser extension";
+    mainProgram = "grasp_backend";
+    maintainers = with lib.maintainers; [ hiro98 ];
+    homepage = "https://github.com/karlicoss/grasp/";
+    changelog = "https://github.com/karlicoss/grasp/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+  };
+})
