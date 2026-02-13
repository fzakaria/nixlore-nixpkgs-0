From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns-providers.ddns: 0.2.1 -> 0.3.0
Date: Fri, 13 Feb 2026 20:39:48 +0000
Message-ID: <490218.patch.7adb1bf6cd5e@nixpkgs.nixlore.dev>
In-Reply-To: <490218@nixpkgs.nixlore.dev>
References: <490218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490218/commits/7adb1bf6cd5e53e3f3f4c171b51f929745aa3cd2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 66c0b79b15e6dc5e0a22e55fe489b6feb33edfb5)
---
 pkgs/by-name/oc/octodns/providers/ddns/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/ddns/package.nix b/pkgs/by-name/oc/octodns/providers/ddns/package.nix
index 7e85749868dc..73fedba61b34 100644
--- a/pkgs/by-name/oc/octodns/providers/ddns/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/ddns/package.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage rec {
   pname = "octodns-ddns";
-  version = "0.2.1";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-ddns";
     tag = "v${version}";
-    hash = "sha256-n4dTkJT5UmmEqtN5x2zkJe7NQtjXz3gPwwFnOmMIfIs=";
+    hash = "sha256-aIXRlQeh8GpbqxvgTSngFGpQt01K61Z7sVdAgIs7bkM=";
   };
 
   build-system = [
@@ -28,11 +28,6 @@ buildPythonPackage rec {
     requests
   ];
 
-  postPatch = ''
-    substituteInPlace tests/test_octodns_source_ddns.py \
-      --replace-fail "assertEquals" "assertEqual"
-  '';
-
   env.OCTODNS_RELEASE = 1;
 
   pythonImportsCheck = [
