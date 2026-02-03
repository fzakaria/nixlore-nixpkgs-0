From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] caringcarious: init at 0.6
Date: Tue, 03 Feb 2026 20:05:16 +0000
Message-ID: <486665.patch.9f8c04577e2a@nixpkgs.nixlore.dev>
In-Reply-To: <486665@nixpkgs.nixlore.dev>
References: <486665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486665/commits/9f8c04577e2ab27d33a5fc3c147a7768dd1d4b1c
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caringcaribou/package.nix | 51 +++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ca/caringcaribou/package.nix

diff --git a/pkgs/by-name/ca/caringcaribou/package.nix b/pkgs/by-name/ca/caringcaribou/package.nix
new file mode 100644
index 000000000000..58f773c66162
--- /dev/null
+++ b/pkgs/by-name/ca/caringcaribou/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  python3Packages,
+  versionCheckHook,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "caringcaribou";
+  version = "0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CaringCaribou";
+    repo = "caringcaribou";
+    tag = finalAttrs.version;
+    hash = "sha256-x6yDJtyhzUpRLfmXOHkC+IjIcO+oUBrJbNooBX+g+wc=";
+  };
+
+  patches = [
+    # Backport pyproject.toml with entry points
+    (fetchpatch {
+      url = "https://github.com/CaringCaribou/caringcaribou/commit/8ee77ef127f26ae4121ceb2706bbb49513d39785.patch";
+      hash = "sha256-bVbCORfKciojJkVmnB5vmVS/k4T9tDuthqi5wyAuOXg=";
+    })
+    (fetchpatch {
+      url = "https://github.com/CaringCaribou/caringcaribou/commit/f05c5cec0e643654587fd346378be2ad69ef4d17.patch";
+      hash = "sha256-+XyTpB1HGW1/rzUfn8FuKeOMza5JU11iFWfuzpOzO5c=";
+    })
+  ];
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    python-can
+    setuptools
+    doipclient
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    description = "A friendly automatic security exploration tool";
+    license = lib.licenses.gpl3Only;
+    maintainer = lib.maintainers.RossSmyth;
+  };
+})
