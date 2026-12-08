From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] z3: add hello.smt2 installCheck
Date: Tue, 08 Dec 2026 11:38:20 +0000
Message-ID: <599203.patch.8142abac50ad@nixpkgs.nixlore.dev>
In-Reply-To: <599203@nixpkgs.nixlore.dev>
References: <599203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599203/commits/8142abac50adcca1eb7fbd8b5591a3f993914c8c
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z3/z3/package.nix      | 2 ++
 pkgs/by-name/z3/z3/tests/hello.smt2 | 8 ++++++++
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/by-name/z3/z3/tests/hello.smt2

diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index 0ac84f36d3ae..94edfc11fa66 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -150,6 +150,8 @@ stdenv.mkDerivation (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
 
+    [[ "$("$out/bin/z3" ${./tests/hello.smt2})" == $'sat\n1' ]]
+
     ${lib.optionalString pythonBindings ''
       PYTHONPATH="$python/${python3Packages.python.sitePackages}:$PYTHONPATH" \
         ${python3Packages.python.pythonOnBuildForHost.interpreter} - <<'PY'
diff --git a/pkgs/by-name/z3/z3/tests/hello.smt2 b/pkgs/by-name/z3/z3/tests/hello.smt2
new file mode 100644
index 000000000000..4f860aaf3140
--- /dev/null
+++ b/pkgs/by-name/z3/z3/tests/hello.smt2
@@ -0,0 +1,8 @@
+(declare-const x Int)
+
+(assert (> x 0))
+(assert (< x 2))
+
+(check-sat)
+
+(eval x)
