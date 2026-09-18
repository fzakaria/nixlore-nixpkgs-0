From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aw-watcher-steam: init at 0-unstable-2025-06-16
Date: Fri, 18 Sep 2026 16:17:56 +0000
Message-ID: <564642.patch.6a259ddee155@nixpkgs.nixlore.dev>
In-Reply-To: <564642@nixpkgs.nixlore.dev>
References: <564642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564642/commits/6a259ddee155a4b962d4fd21b860a76f8fd9ad6e
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aw-watcher-steam/package.nix | 44 ++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/aw/aw-watcher-steam/package.nix

diff --git a/pkgs/by-name/aw/aw-watcher-steam/package.nix b/pkgs/by-name/aw/aw-watcher-steam/package.nix
new file mode 100644
index 000000000000..791bd9909a21
--- /dev/null
+++ b/pkgs/by-name/aw/aw-watcher-steam/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "aw-watcher-steam";
+  version = "0-unstable-2025-06-16";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Edwardsoen";
+    repo = "aw-watcher-steam";
+    rev = "55ea988994acfbf729fa43612f2057a310c1cc8f";
+    hash = "sha256-wd+q83MlgMeiYSHQwMtszwnDrkaDN3yVkV/P5HsU89U=";
+  };
+
+  build-system = [
+    python3Packages.poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    aw-client
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "aw_watcher_steam"
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/Edwardsoen/aw-watcher-steam";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      atemu
+    ];
+    mainProgram = "aw-watcher-steam";
+  };
+})
