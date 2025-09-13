From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkosi: allow use of python3 from tools tree
Date: Sat, 13 Sep 2025 14:56:22 +0000
Message-ID: <442643.patch.ed2fe86629c5@nixpkgs.nixlore.dev>
In-Reply-To: <442643@nixpkgs.nixlore.dev>
References: <442643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442643/commits/ed2fe86629c5faaa65abb4d158fa3e96efa21663
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An mkosi tools tree provides all of the necessary programs for building
images in a little sandbox that cannot access any of the nix store from
the actual host.
---
 ...-binaries-instead-of-Python-interpreter.patch | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/virtualization/mkosi/0001-Use-wrapped-binaries-instead-of-Python-interpreter.patch b/pkgs/tools/virtualization/mkosi/0001-Use-wrapped-binaries-instead-of-Python-interpreter.patch
index ceef5300079d..4ca73670a0ca 100644
--- a/pkgs/tools/virtualization/mkosi/0001-Use-wrapped-binaries-instead-of-Python-interpreter.patch
+++ b/pkgs/tools/virtualization/mkosi/0001-Use-wrapped-binaries-instead-of-Python-interpreter.patch
@@ -8,9 +8,9 @@ Rather than calling ukify and mkosi with sys.executable, which doesn't use the P
 Signed-off-by: Moritz Sanft <58110325+msanft@users.noreply.github.com>
 ---
  mkosi/__init__.py   | 17 +++++++----------
- mkosi/bootloader.py |  5 +----
+ mkosi/bootloader.py |  3 +--
  mkosi/run.py        |  8 ++++----
- 3 files changed, 12 insertions(+), 18 deletions(-)
+ 3 files changed, 12 insertions(+), 16 deletions(-)
 
 diff --git a/mkosi/__init__.py b/mkosi/__init__.py
 index 65cac772bf1fc9feabec5740ed89a958ba406125..c0debc09a76f36ae878bd172294eee6637b95bcb 100644
@@ -98,18 +98,16 @@ index 65cac772bf1fc9feabec5740ed89a958ba406125..c0debc09a76f36ae878bd172294eee66
          die(
              f"Found '{ukify}' with version {v} but version {version} or newer is required to {reason}.",
 diff --git a/mkosi/bootloader.py b/mkosi/bootloader.py
-index 6f112b854f72a8863dc5e7348f0154851d3dda96..8fdf2c5df7950c032bfcd36d89f7824e86ec9173 100644
+index 6f112b854f72a8863dc5e7348f0154851d3dda96..28b32b9c8fcaa7c49a7d69e7e303ccf332d47d58 100644
 --- a/mkosi/bootloader.py
 +++ b/mkosi/bootloader.py
-@@ -268,10 +268,7 @@ def find_signed_grub_image(context: Context) -> Optional[Path]:
- 
- 
+@@ -270,8 +270,7 @@ def find_signed_grub_image(context: Context) -> Optional[Path]:
  def python_binary(config: Config) -> PathString:
--    # If there's no tools tree, prefer the interpreter from MKOSI_INTERPRETER. If there is a tools
--    # tree, just use the default python3 interpreter.
+     # If there's no tools tree, prefer the interpreter from MKOSI_INTERPRETER. If there is a tools
+     # tree, just use the default python3 interpreter.
 -    exe = Path(sys.executable)
 -    return "python3" if config.tools_tree or not exe.is_relative_to("/usr") else exe
-+    return "@PYTHON_PEFILE@"
++    return "python3" if config.tools_tree else "@PYTHON_PEFILE@"
  
  
  def extract_pe_section(context: Context, binary: Path, section: str, output: Path) -> Path:
