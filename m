From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch: print logs when tests fail
Date: Tue, 06 Oct 2026 02:23:43 +0000
Message-ID: <570716.patch.f35ac5605fbf@nixpkgs.nixlore.dev>
In-Reply-To: <570716@nixpkgs.nixlore.dev>
References: <570716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570716/commits/f35ac5605fbf3f640c96fc591c317c5551a6abef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dump the test directory on failure like ovn does. This should help us
debugging test failures when they happen.

(cherry picked from commit d7d953e92bde6dbb87888110c858e1d399c17710)
---
 pkgs/by-name/op/openvswitch/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index 74222ad18979..60affdc9cfa6 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -129,6 +129,18 @@ stdenv.mkDerivation (finalAttrs: {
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
