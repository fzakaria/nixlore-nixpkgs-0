From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch: print logs when tests fail
Date: Tue, 06 Oct 2026 01:39:48 +0000
Message-ID: <570697.patch.d7d953e92bde@nixpkgs.nixlore.dev>
In-Reply-To: <570697@nixpkgs.nixlore.dev>
References: <570697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570697/commits/d7d953e92bde6dbb87888110c858e1d399c17710
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dump the test directory on failure like ovn does. This should help us
debugging test failures when they happen.
---
 pkgs/by-name/op/openvswitch/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index db5aca0d872c..85541ae0868f 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -130,6 +130,18 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs tests/
   '';
 
+  checkPhase = ''
+    runHook preCheck
+
+    if ! make check; then
+      echo "Some tests failed. Collecting logs for analysis..."
+      find tests/testsuite.dir -type f -exec echo "==== Contents of {} ====" \; -exec cat {} \;
+      exit 1
+    fi
+
+    runHook postCheck
+  '';
+
   nativeCheckInputs = [
     iproute2
     openssl
