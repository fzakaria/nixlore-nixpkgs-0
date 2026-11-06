From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python3Packages.meteo-lt-pkg: fix test execution after data hardcoded in the tests
Date: Fri, 06 Nov 2026 01:25:04 +0000
Message-ID: <583840.patch.1b90b8425144@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/1b90b8425144203aa6bf852ebbc6a06c0de5aaa6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meteo-lt-pkg/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/meteo-lt-pkg/default.nix b/pkgs/development/python-modules/meteo-lt-pkg/default.nix
index b84021421cf9..29fb4d8a630b 100644
--- a/pkgs/development/python-modules/meteo-lt-pkg/default.nix
+++ b/pkgs/development/python-modules/meteo-lt-pkg/default.nix
@@ -20,6 +20,13 @@ buildPythonPackage rec {
     hash = "sha256-BOLmU4Hj/vL8HUrRJ0mC2s/rPOXI5kqPQPsL7a8rip8=";
   };
 
+  postPatch = ''
+    # tests do not freeze time properly
+    # https://github.com/Brunas/meteo_lt-pkg/issues/62
+    substituteInPlace tests/test_warnings_processor.py \
+      --replace-fail "2026" "2099"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
