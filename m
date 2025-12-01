From: "Philip Johansson" <philip@phlipphlop.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbit-manage: init at 4.6.5
Date: Mon, 01 Dec 2025 06:27:38 +0000
Message-ID: <466747.patch.4796de62dc3e@nixpkgs.nixlore.dev>
In-Reply-To: <466747@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747/commits/4796de62dc3ed4a9a13c47a9d87f3a23ddd464a8
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbit-manage/package.nix | 71 +++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/qb/qbit-manage/package.nix

diff --git a/pkgs/by-name/qb/qbit-manage/package.nix b/pkgs/by-name/qb/qbit-manage/package.nix
new file mode 100644
index 000000000000..e3dc8f09d75f
--- /dev/null
+++ b/pkgs/by-name/qb/qbit-manage/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  testers,
+  nix-update-script,
+  qbit-manage,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "qbit-manage";
+  version = "4.6.5";
+
+  src = fetchFromGitHub {
+    owner = "StuffAnThings";
+    repo = "qbit_manage";
+    tag = "v${version}";
+    hash = "sha256-JCsbf2mPRhs7Mbekl946G/y/CSNSSvQBLvlwVy/Avcg=";
+  };
+
+  pyproject = true;
+  build-system = [ python3Packages.setuptools ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "==" ">=" \
+      --replace "bencodepy" "bencode.py"
+  '';
+
+  dependencies = with python3Packages; [
+    argon2-cffi
+    bencode-py
+    croniter
+    fastapi
+    gitpython
+    humanize
+    pytimeparse2
+    qbittorrent-api
+    requests
+    retrying
+    ruamel-yaml
+    slowapi
+    uvicorn
+  ];
+
+  pythonRelaxDeps = [
+    "fastapi"
+    "gitpython"
+    "humanize"
+    "ruamel.yaml"
+    "uvicorn"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      version = testers.testVersion {
+        package = qbit-manage;
+        command = "env HOME=$TMPDIR qbit-manage --version";
+      };
+    };
+  };
+
+  meta = {
+    description = "This tool will help manage tedious tasks in qBittorrent and automate them";
+    homepage = "https://github.com/StuffAnThings/qbit_manage";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ flyingpeakock ];
+    platforms = lib.platforms.all;
+    mainProgram = "qbit-manage";
+  };
+}
