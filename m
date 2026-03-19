From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/82] nixos/nspawn-container: add support for shared directory
Date: Thu, 19 Mar 2026 06:10:09 +0000
Message-ID: <501226.patch.a88839a9011e@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/a88839a9011e380fec88921fb38c90838ecbcada
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jeremy Fleischman <jeremyfleischman@gmail.com>
---
 .../run-nspawn/src/run_nspawn/__init__.py          | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
index 99f50038fd7c..d6fe8f4958fc 100644
--- a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
+++ b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
@@ -126,6 +126,7 @@ def mk_veth(
 def run(
     container_name: str,
     root_dir_str: str,
+    shared_dir_str: typing.Optional[str],
     interfaces: dict,
     nspawn_options: list[str],
     init: str,
@@ -166,12 +167,19 @@ def run(
                 flush=True,
             )
 
+        shared_dir = Path(shared_dir_str) if shared_dir_str else None
+
         cp = subprocess.Popen(
             [
                 "@systemd-nspawn@",
                 *nspawn_options,
                 f"--directory={root_dir}",
                 f"--network-namespace-path={netns.path}",
+                *(
+                    [f"--bind={shared_dir}:/tmp/shared"]
+                    if shared_dir is not None
+                    else []
+                ),
                 init,
                 *cmdline,
             ],
@@ -218,6 +226,11 @@ def main():
         required=True,
         help="Path to container root directory (overridable with RUN_NSPAWN_ROOT_DIR)",
     )
+    arg_parser.add_argument(
+        "--shared-dir",
+        required=False,
+        help="Path to a shared directory to bind-mount into the container at /tmp/shared (overridable with RUN_NSPAWN_SHARED_DIR)",
+    )
     arg_parser.add_argument(
         "--interfaces-json",
         dest="interfaces",
@@ -239,6 +252,7 @@ def main():
     run(
         container_name=args.container_name,
         root_dir_str=os.getenv("RUN_NSPAWN_ROOT_DIR", default=args.root_dir),
+        shared_dir_str=os.getenv("RUN_NSPAWN_SHARED_DIR", default=args.shared_dir),
         interfaces=args.interfaces,
         nspawn_options=nspawn_options,
         init=args.init,
