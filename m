From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.uv: account for new binary lookup methods
Date: Sat, 09 Aug 2025 00:01:22 +0000
Message-ID: <432133.patch.b21d6348cd7a@nixpkgs.nixlore.dev>
In-Reply-To: <432133@nixpkgs.nixlore.dev>
References: <432133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432133/commits/b21d6348cd7a9b98f812737ec63ce62dfd7ba3ae
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uv's Python module now searches for the binary in more multiple places.
Should the user have installed a separate version of the binary, then the Python module
can consider those first, then fallback to nixpkgs' uv
---
 pkgs/development/python-modules/uv/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/uv/default.nix b/pkgs/development/python-modules/uv/default.nix
index 2ab81cf60602..a89e43451ec8 100644
--- a/pkgs/development/python-modules/uv/default.nix
+++ b/pkgs/development/python-modules/uv/default.nix
@@ -17,11 +17,12 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   postPatch =
-    # Do not rely on path lookup at runtime to find the uv binary.
-    # Use the propagated binary instead.
+    # Add the path to the uv binary as a fallback after other path search methods have been exhausted
     ''
       substituteInPlace python/uv/_find_uv.py \
-        --replace-fail '"""Return the uv binary path."""' "return '${lib.getExe uv}'"
+        --replace-fail \
+        'sysconfig.get_path("scripts", scheme=_user_scheme()),' \
+        'sysconfig.get_path("scripts", scheme=_user_scheme()), "${builtins.baseNameOf (lib.getExe uv)}",'
     ''
     # Sidestep the maturin build system in favour of reusing the binary already built by nixpkgs,
     # to avoid rebuilding the uv binary for every active python package set.
