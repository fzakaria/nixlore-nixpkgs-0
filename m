From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/test-driver: reject unprivileged container runs early
Date: Sat, 17 Oct 2026 16:32:05 +0000
Message-ID: <575323.patch.089d9d55f774@nixpkgs.nixlore.dev>
In-Reply-To: <575323@nixpkgs.nixlore.dev>
References: <575323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575323/commits/089d9d55f77414b6e33c8630547af1e0e95f1160
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/__init__.py        | 9 ++++++++-
 .../run-nspawn/src/run_nspawn/__init__.py                | 5 ++---
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
index 568ac5758d05..2ff2950d31ef 100644
--- a/nixos/lib/test-driver/src/test_driver/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/__init__.py
@@ -141,6 +141,14 @@ def main() -> None:
 
     args = arg_parser.parse_args()
 
+    config = load_driver_configuration(args.config)
+    if config.containers and os.geteuid() != 0:
+        arg_parser.exit(
+            1,
+            "nixos-test-driver: systemd-nspawn containers require root; "
+            "rerun the test driver as root (for example, with sudo).\n",
+        )
+
     if "--keep-vm-state" in sys.argv:
         warnings.warn(
             "The flag '--keep-vm-state' is deprecated. Use '--keep-machine-state' instead.",
@@ -168,7 +176,6 @@ def main() -> None:
     if args.debug_hook_attach is not None:
         debugger = Debug(logger, args.debug_hook_attach)
 
-    config = load_driver_configuration(args.config)
     if args.test_script is not None:
         config.test_script = args.test_script
 
diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
index bbf4edcc7cb2..74709bd171f6 100644
--- a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
+++ b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
@@ -169,9 +169,8 @@ def run(
         level=logging.WARNING,
     )
 
-    assert os.geteuid() == 0, (
-        f"systemd-nspawn requires root to work. You are {os.geteuid()}"
-    )
+    if os.geteuid() != 0:
+        sys.exit("systemd-nspawn requires root; rerun run-nspawn as root.")
 
     root_dir = Path(root_dir_str)
 
