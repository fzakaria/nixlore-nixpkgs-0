From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ovn: Print failed test logs.
Date: Fri, 12 Dec 2025 02:09:14 +0000
Message-ID: <470037.patch.6ea552c4567a@nixpkgs.nixlore.dev>
In-Reply-To: <470037@nixpkgs.nixlore.dev>
References: <470037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470037/commits/6ea552c4567a8f69e64aa079b3c9a88c48038a13
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will help to understand why a particular test run may have failed.
---
 pkgs/by-name/ov/ovn/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index ea392ce3e4c3..f708616fbd66 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -154,6 +154,18 @@ stdenv.mkDerivation (finalAttrs: {
     touch $OVS_RESOLV_CONF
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
   passthru.updateScript = nix-update-script { };
 
   meta = {
