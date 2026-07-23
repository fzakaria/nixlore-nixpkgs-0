From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] xonsh.xontribs.xontrib-jupyter: 0.3.2 -> 0.4.0
Date: Thu, 23 Jul 2026 19:15:04 +0000
Message-ID: <544985.patch.f65022eefa6a@nixpkgs.nixlore.dev>
In-Reply-To: <544985@nixpkgs.nixlore.dev>
References: <544985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544985/commits/f65022eefa6afa22f4568e113d52d2e454077ab4
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xontribs/xontrib-jupyter/default.nix      | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-jupyter/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-jupyter/default.nix
index a4ff04bba4e2..d38a576b7212 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xontrib-jupyter/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-jupyter/default.nix
@@ -3,7 +3,9 @@
   buildPythonPackage,
   fetchFromGitHub,
 
-  poetry-core,
+  hatchling,
+  hatch-vcs,
+  ipykernel,
   jupyter-client,
   writableTmpDirAsHomeHook,
   pytestCheckHook,
@@ -13,29 +15,23 @@
 
 buildPythonPackage rec {
   pname = "xontrib-jupyter";
-  version = "0.3.2";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xonsh";
     repo = "xontrib-jupyter";
     tag = "v${version}";
-    hash = "sha256-gf+jyA2il7MD+Moez/zBYpf4EaPiNcgr5ZrJFK4uD2k=";
+    hash = "sha256-3Nmp7fmIgRvSpxog3Hu9jyqYzC/m/jnmEgmvPZvFCT8=";
   };
 
-  prePatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'xonsh = ">=0.12"' ""
-
-    substituteInPlace xonsh_jupyter/shell.py \
-      --replace-fail 'xonsh.base_shell' 'xonsh.shells.base_shell'
-  '';
-
   build-system = [
-    poetry-core
+    hatchling
+    hatch-vcs
   ];
 
   dependencies = [
+    ipykernel
     jupyter-client
   ];
 
