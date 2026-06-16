From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] send-lxmf: init at 0-unstable-2026-05-15
Date: Tue, 16 Jun 2026 13:47:16 +0000
Message-ID: <532330.patch.8fe00a5db6a5@nixpkgs.nixlore.dev>
In-Reply-To: <532330@nixpkgs.nixlore.dev>
References: <532330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532330/commits/8fe00a5db6a587edc76ab8aca5cf3e963b20145f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/send-lxmf/env-vars.patch | 40 ++++++++++++++
 pkgs/by-name/se/send-lxmf/package.nix    | 68 ++++++++++++++++++++++++
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/se/send-lxmf/env-vars.patch
 create mode 100644 pkgs/by-name/se/send-lxmf/package.nix

diff --git a/pkgs/by-name/se/send-lxmf/env-vars.patch b/pkgs/by-name/se/send-lxmf/env-vars.patch
new file mode 100644
index 000000000000..a16720b294c0
--- /dev/null
+++ b/pkgs/by-name/se/send-lxmf/env-vars.patch
@@ -0,0 +1,40 @@
+diff --git a/send_lxmf/lib.py b/send_lxmf/lib.py
+index 8312c22fd2..1b671e3bb7 100644
+--- a/send_lxmf/lib.py
++++ b/send_lxmf/lib.py
+@@ -2,17 +2,30 @@
+
+ import os
+ import time
++from pathlib import Path
+ from typing import Any, Optional
+
+ import filelock
+ import LXMF
+ import RNS
+
+-SYSTEM_IDENTITY_PATH = "/var/lib/send-lxmf/identity"
+-SYSTEM_STORAGE_PATH = "/var/lib/send-lxmf/storage"
+-SYSTEM_LOCK_PATH = "/var/lib/send-lxmf/sending.lock"
+-SYSTEM_CONFIG_PATH = "/var/lib/send-lxmf/config"
+-
++home = Path.home()
++
++state_home = os.environ.get(
++    "XDG_STATE_HOME",
++    os.path.join(home, ".local", "state"),
++)
++
++config_home = os.environ.get(
++    "XDG_CONFIG_HOME",
++    os.path.join(home, ".config"),
++)
++
++SYSTEM_STATE_PATH = os.path.join(state_home, "send-lxmf")
++SYSTEM_IDENTITY_PATH = os.path.join(SYSTEM_STATE_PATH, "identity")
++SYSTEM_STORAGE_PATH = os.path.join(SYSTEM_STATE_PATH, "storage")
++SYSTEM_LOCK_PATH = os.path.join(SYSTEM_STATE_PATH, "sending.lock")
++SYSTEM_CONFIG_PATH = os.path.join(config_home, "send-lxmf", "config")
+
+ class LXMFError(Exception):
+     """Base exception for LXMF sending errors."""
diff --git a/pkgs/by-name/se/send-lxmf/package.nix b/pkgs/by-name/se/send-lxmf/package.nix
new file mode 100644
index 000000000000..17986a47208d
--- /dev/null
+++ b/pkgs/by-name/se/send-lxmf/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitea,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "send-lxmf";
+  version = "0-unstable-2026-05-15";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "melsner";
+    repo = "send-lxmf";
+    rev = "c8b28d5390d7ac334e48d5fe9fd16a864ae73abe";
+    hash = "sha256-bTBYHU4gbm9W1t93Ig5SiTFcMwa+J33cf4RsRZbclaA=";
+  };
+
+  patches = [
+    # Don't use a static directory in `/var/lib/send-lxmf`,
+    # as this is not writable for unpriviledged users and thus prevents the
+    # program from running without additional configuration.
+    # This patch allow the user to specify environment variables to configure
+    # the directories used for storing the program's state, and falls back to a
+    # directory in the user's home directory if the environment variables are
+    # not set.
+    # The environment variables are XDG_STATE_HOME and XDG_CONFIG_HOME.
+    ./env-vars.patch
+  ];
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    rns
+    filelock
+    lxmf
+    markdownify
+  ];
+
+  optional-dependencies = with python3Packages; {
+    dev = [
+      pytest
+    ];
+    integration = [
+      pytest
+      requests
+    ];
+  };
+
+  pythonImportsCheck = [
+    "send_lxmf"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Send LXMF messages over the Reticulum network from the command line";
+    homepage = "https://codeberg.org/melsner/send-lxmf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "send-lxmf";
+  };
+})
