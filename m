From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] gst-plugins-bad: enable tests
Date: Wed, 12 Aug 2026 11:53:59 +0000
Message-ID: <551844.patch.39b1037bd121@nixpkgs.nixlore.dev>
In-Reply-To: <551844@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844/commits/39b1037bd1216bf2973667a296f88763fac75e23
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/bad/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 03a7de66246c..a0ce18bc4285 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -460,7 +460,15 @@ stdenv.mkDerivation (finalAttrs: {
   # that trip up clang with format security enabled.
   hardeningDisable = [ "format" ];
 
-  doCheck = false; # fails 20 out of 58 tests, expensive
+  doCheck = true;
+
+  disabledTests = [
+    "elements_dashsink"
+    "elements_rtpsrc"
+    "elements_rtpsink"
+    "elements_srtp"
+    "elements_webrtcbin"
+  ];
 
   preFixup = ''
     moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
