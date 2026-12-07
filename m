From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linphonePackages.belle-sip: use nixpkgs' `httplib` instead of the vendored one
Date: Mon, 07 Dec 2026 09:20:35 +0000
Message-ID: <598670.patch.2341bf241e50@nixpkgs.nixlore.dev>
In-Reply-To: <598670@nixpkgs.nixlore.dev>
References: <598670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598670/commits/2341bf241e50be4fbfd5d56b3092176acd22cba5
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aace9e934f3000e459cbe76a366224cddba8047f)
---
 .../linphone/belle-sip/default.nix            | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/belle-sip/default.nix b/pkgs/applications/networking/instant-messengers/linphone/belle-sip/default.nix
index 41890249a381..a3d7ed4cf319 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/belle-sip/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/belle-sip/default.nix
@@ -7,6 +7,7 @@
   zlib,
   python3,
   mkLinphoneDerivation,
+  httplib,
 }:
 mkLinphoneDerivation {
   pname = "belle-sip";
@@ -28,6 +29,27 @@ mkLinphoneDerivation {
     ]
   );
 
+  # Upstream uses a vendored fork of `cpp-httplib`, which we don't,
+  # so to allow downstream dependencies to find ours, we need to ensure
+  # they actually look for it.
+  postPatch = ''
+    substituteInPlace cmake/BelleSIPConfig.cmake.in \
+      --replace-fail \
+        'include("''${CMAKE_CURRENT_LIST_DIR}/BelleSIPTargets.cmake")' \
+        'include(CMakeFindDependencyMacro)
+        if(@ENABLE_UNIT_TESTS@)
+        find_dependency(httplib)
+        endif()
+        include("''${CMAKE_CURRENT_LIST_DIR}/BelleSIPTargets.cmake")'
+  '';
+
+  preConfigure = ''
+    rm -rf ./tester/cpp-httplib
+    ln -s ${httplib.src} ./tester/cpp-httplib
+  '';
+
+  buildInputs = [ httplib ];
+
   propagatedBuildInputs = [
     libantlr3c
     bctoolbox
