From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] z3: install Python distribution metadata
Date: Wed, 28 Oct 2026 08:09:12 +0000
Message-ID: <579961.patch.3f7d1d6471dd@nixpkgs.nixlore.dev>
In-Reply-To: <579961@nixpkgs.nixlore.dev>
References: <579961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579961/commits/3f7d1d6471dd70eefe99c5424f803639dc9db572
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate z3-solver distribution metadata from upstream setup.py and check that its version matches the imported bindings.
This allows Python dependency metadata checks to recognize the installed distribution.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/z3/z3/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index 71ad23384aab..63a484cb1ba8 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -120,6 +120,12 @@ stdenv.mkDerivation (finalAttrs: {
       # delete dangling symlink
       rm -f $python/${python3Packages.python.sitePackages}/z3/libz3.so.*
       ln -sf $lib/lib $python/${python3Packages.python.sitePackages}/z3/lib
+
+      # Generate upstream's Python distribution metadata without rebuilding Z3.
+      pushd ../src/api/python
+      ${python3Packages.python.pythonOnBuildForHost.interpreter} setup.py egg_info \
+        --egg-base "$python/${python3Packages.python.sitePackages}"
+      popd
     '';
 
   doInstallCheck = true;
@@ -133,6 +139,16 @@ stdenv.mkDerivation (finalAttrs: {
     "z3"
   ];
 
+  postInstallCheck = lib.optionalString pythonBindings ''
+    PYTHONPATH="$python/${python3Packages.python.sitePackages}:$PYTHONPATH" \
+      ${python3Packages.python.pythonOnBuildForHost.interpreter} - <<'PY'
+    import importlib.metadata
+    import z3
+
+    assert importlib.metadata.version("z3-solver") == ".".join(map(str, z3.get_version()))
+    PY
+  '';
+
   outputs = [
     "out"
     "lib"
