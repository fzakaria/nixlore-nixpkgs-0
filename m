From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nspawn-container: fix teardown of ephemeral containers
Date: Mon, 07 Sep 2026 19:06:07 +0000
Message-ID: <560992.patch.f46a750473fc@nixpkgs.nixlore.dev>
In-Reply-To: <560992@nixpkgs.nixlore.dev>
References: <560992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560992/commits/f46a750473fcc00ec7759d2e16d92fb55389a39d
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../run-nspawn/src/run_nspawn/__init__.py      | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
index bbf4edcc7cb2..acb3decb1bff 100644
--- a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
+++ b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
@@ -229,14 +229,16 @@ def run(
             # "Linux file attributes". Please improve this if you run into this!
             #
             # [0]: https://github.com/NixOS/nixpkgs/blob/d1eff395720e1fe15838263642a2bc1dca1eea32/nixos/modules/system/activation/activation-script.nix#L281
-            subprocess.run(
-                [
-                    "@chattr@",
-                    "-i",
-                    root_dir / "var/empty",
-                ],
-                check=True,
-            )
+            empty_dir = root_dir / "var/empty"
+            if empty_dir.exists():
+                subprocess.run(
+                    [
+                        "@chattr@",
+                        "-i",
+                        empty_dir,
+                    ],
+                    check=True,
+                )
 
         sys.exit(exit_code)
 
