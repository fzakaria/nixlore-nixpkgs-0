From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitfetch: init at 1.2.1
Date: Thu, 23 Oct 2025 17:38:42 +0000
Message-ID: <454978.patch.6c8c69dd58b7@nixpkgs.nixlore.dev>
In-Reply-To: <454978@nixpkgs.nixlore.dev>
References: <454978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454978/commits/6c8c69dd58b7e77c3d61b61257bffe79087f887e
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitfetch/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitfetch/package.nix

diff --git a/pkgs/by-name/gi/gitfetch/package.nix b/pkgs/by-name/gi/gitfetch/package.nix
new file mode 100644
index 000000000000..7f0f5636a118
--- /dev/null
+++ b/pkgs/by-name/gi/gitfetch/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gh,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "gitfetch";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Matars";
+    repo = "gitfetch";
+    tag = "v${version}";
+    hash = "sha256-2cOfVv/snhluazyjwDuHEbbMq3cK+bsKYnnRmby0JDo=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    requests
+    readchar
+  ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        gh
+      ]
+    }"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Neofetch-style CLI tool for git provider statistics";
+    homepage = "https://github.com/Matars/gitfetch";
+    mainProgram = "gitfetch";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ lonerOrz ];
+  };
+}
