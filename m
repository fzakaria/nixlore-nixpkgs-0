From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/65] python3Packages.passagemath-runtimes: init at 10.8.13
Date: Wed, 11 Nov 2026 18:51:50 +0000
Message-ID: <586858.patch.bf2a3954efe9@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/bf2a3954efe94499b690fcfc8631398a37c2b5b8
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aggregate package of all the passagemath-runtime-* packages
---
 .../passagemath-runtimes/default.nix          | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-runtimes/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-runtimes/default.nix b/pkgs/development/python-modules/passagemath/passagemath-runtimes/default.nix
new file mode 100644
index 000000000000..f701f6277271
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-runtimes/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  passagemath-runtime-fflas-ffpack,
+  passagemath-runtime-gap,
+  passagemath-runtime-givaro,
+  passagemath-runtime-linbox,
+  passagemath-runtime-singular,
+}:
+
+buildPythonPackage {
+  pname = "passagemath-runtimes";
+  version = "10.8.13";
+
+  pyproject = false;
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"
+    runHook postInstall
+  '';
+
+  dependencies = [
+    passagemath-runtime-fflas-ffpack
+    passagemath-runtime-gap
+    passagemath-runtime-givaro
+    passagemath-runtime-linbox
+    passagemath-runtime-singular
+  ];
+
+  meta = {
+    description = "Runtime configuration packages for PassageMath";
+    longDescription = ''
+      Collects the Nix runtime configuration packages for PassageMath, providing
+      the paths to FFLAS-FFPACK, GAP, Givaro, LinBox, and Singular through
+      `sage.config`.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.mit;
+  };
+}
