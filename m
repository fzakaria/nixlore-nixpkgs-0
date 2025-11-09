From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] calendar-cli: run tests
Date: Sun, 09 Nov 2025 00:34:40 +0000
Message-ID: <459917.patch.057c0395f853@nixpkgs.nixlore.dev>
In-Reply-To: <459917@nixpkgs.nixlore.dev>
References: <459917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459917/commits/057c0395f85376b7391c79ccac7386c150025910
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calendar-cli/package.nix | 29 ++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calendar-cli/package.nix b/pkgs/by-name/ca/calendar-cli/package.nix
index 38c5e282c063..88af1e0efe2b 100644
--- a/pkgs/by-name/ca/calendar-cli/package.nix
+++ b/pkgs/by-name/ca/calendar-cli/package.nix
@@ -3,6 +3,10 @@
   python3,
   fetchFromGitHub,
   nixosTests,
+  perl,
+  radicale,
+  which,
+  xandikos,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -17,6 +21,13 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-w35ySLnfxXZR/a7BrPLYqXs2kqkuYhh5PcgNxJqjDtE=";
   };
 
+  postPatch = ''
+    patchShebangs tests
+    substituteInPlace tests/test_calendar-cli.sh \
+      --replace-fail "../bin/calendar-cli.py" "$out/bin/calendar-cli" \
+      --replace-fail "../bin/calendar-cli" "$out/bin/calendar-cli"
+  '';
+
   build-system = with python3.pkgs; [
     setuptools
   ];
@@ -31,8 +42,22 @@ python3.pkgs.buildPythonApplication rec {
     six
   ];
 
-  # tests require networking
-  doCheck = false;
+  nativeCheckInputs = [
+    perl
+    (python3.pkgs.toPythonModule (radicale.override { inherit python3; }))
+    which
+    xandikos
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    pushd tests
+    ./test_calendar-cli.sh
+    popd
+
+    runHook postCheck
+  '';
 
   passthru.tests = {
     inherit (nixosTests) radicale;
