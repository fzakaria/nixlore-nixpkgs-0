From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dm-tree: fix build with __structuredAttrs
Date: Mon, 12 Oct 2026 22:10:59 +0000
Message-ID: <573405.patch.4577918a599a@nixpkgs.nixlore.dev>
In-Reply-To: <573405@nixpkgs.nixlore.dev>
References: <573405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573405/commits/4577918a599a278b642a9efb7d11d86d2ffdd559
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__structuredAttrs is now enabled by default for python packages. this
means that the current way of passing cmakeFlags, by interpreting it as
string in the environment variable, no longer works; it now becomes a
regular bash array. to work around this, we expand it directly in nix.

the other alternative i can think of is using
'import json; cmake_args = json.load(open(os.environ["NIX_ATTRS_JSON_FILE"])).get("cmakeFlags", []) + ['
but i'm not sure that's much better either.
---
 pkgs/development/python-modules/dm-tree/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
index 45792a3f70d5..e6d6f3c25105 100644
--- a/pkgs/development/python-modules/dm-tree/default.nix
+++ b/pkgs/development/python-modules/dm-tree/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     substituteInPlace setup.py \
       --replace-fail \
         "cmake_args = [" \
-        'cmake_args = [ *os.environ.get("cmakeFlags", "").split(),'
+        "cmake_args = [ *\"''${cmakeFlags[*]}\".split(),"
   '';
   cmakeFlags = [
     (lib.cmakeBool "USE_SYSTEM_ABSEIL" true)
