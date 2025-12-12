From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/nspawn-container: rename initArgs to cmdline
Date: Fri, 12 Dec 2025 21:20:52 +0000
Message-ID: <470248.patch.7ba279d21ece@nixpkgs.nixlore.dev>
In-Reply-To: <470248@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248/commits/7ba279d21ece354fe6385eaf77e86268bf8c4c24
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nspawn-container/default.nix     | 4 ++--
 .../nspawn-container/run-nspawn/src/run_nspawn/__init__.py    | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
index a04120d277dd..f7f7016289e0 100644
--- a/nixos/modules/virtualisation/nspawn-container/default.nix
+++ b/nixos/modules/virtualisation/nspawn-container/default.nix
@@ -120,7 +120,7 @@ in
       default = vlansNumbered // cfg.interfaces;
     };
 
-    virtualisation.initArgs = lib.mkOption {
+    virtualisation.cmdline = lib.mkOption {
       type = types.listOf types.str;
       default = [ ];
       example = [
@@ -249,7 +249,7 @@ in
             interfaces=${toPythonExpression (lib.attrValues cfg.allInterfaces)},  # noqa
             nspawn_options=${toPythonExpression config.virtualisation.systemd-nspawn.options} + sys.argv[1:],  # noqa
             init=${toPythonStr "${config.system.build.toplevel}/init"},  # noqa
-            init_args=${toPythonExpression cfg.initArgs},  # noqa
+            cmdline=${toPythonExpression cfg.cmdline},  # noqa
           )
         '';
   };
diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
index 76b1d414f732..333bd5634366 100644
--- a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
+++ b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
@@ -130,7 +130,7 @@ def run(
     interfaces: dict,
     nspawn_options: list[str],
     init: str,
-    init_args: list[str],
+    cmdline: list[str],
 ) -> None:
     logging.basicConfig(
         format=f"nixos-nspawn({container_name}): %(message)s",
@@ -174,7 +174,7 @@ def run(
                 f"--directory={root_dir}",
                 f"--network-namespace-path={netns.path}",
                 init,
-                *init_args,
+                *cmdline,
             ],
             preexec_fn=print_pid,
         )
