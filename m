From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] z3: move python metadata check to installCheckPhase
Date: Tue, 08 Dec 2026 11:38:19 +0000
Message-ID: <599203.patch.c600d8820061@nixpkgs.nixlore.dev>
In-Reply-To: <599203@nixpkgs.nixlore.dev>
References: <599203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599203/commits/c600d88200611a30e902c3122fe949eecdab10f2
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z3/z3/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index a8afcef35c90..0ac84f36d3ae 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -147,14 +147,20 @@ stdenv.mkDerivation (finalAttrs: {
     "z3"
   ];
 
-  postInstallCheck = lib.optionalString pythonBindings ''
-    PYTHONPATH="$python/${python3Packages.python.sitePackages}:$PYTHONPATH" \
-      ${python3Packages.python.pythonOnBuildForHost.interpreter} - <<'PY'
-    import importlib.metadata
-    import z3
-
-    assert importlib.metadata.version("z3-solver") == ".".join(map(str, z3.get_version()))
-    PY
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    ${lib.optionalString pythonBindings ''
+      PYTHONPATH="$python/${python3Packages.python.sitePackages}:$PYTHONPATH" \
+        ${python3Packages.python.pythonOnBuildForHost.interpreter} - <<'PY'
+      import importlib.metadata
+      import z3
+
+      assert importlib.metadata.version("z3-solver") == ".".join(map(str, z3.get_version()))
+      PY
+    ''}
+
+    runHook postInstallCheck
   '';
 
   outputs = [
