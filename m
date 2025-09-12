From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] ovn: fix test failure due to network sandbox
Date: Fri, 12 Sep 2025 02:25:55 +0000
Message-ID: <442257.patch.adff8f0a2025@nixpkgs.nixlore.dev>
In-Reply-To: <442257@nixpkgs.nixlore.dev>
References: <442257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442257/commits/adff8f0a20256509e943ab60e8f2c3f02ab98c2c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ovn/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index effc66eb89cf..8624371c1ea1 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -45,6 +45,16 @@ stdenv.mkDerivation rec {
     xdp-tools
   ];
 
+  postPatch = ''
+    # One test assumes that the test environment has a network route to
+    # 192.168.0.10 and fails in sandbox. Replace it with localhost.
+    #
+    # The test case checks behavior when the configured ovn-remote is down, so
+    # we can pick any "free" port here.
+    substituteInPlace tests/ovn-controller.at \
+      --replace-fail 192.168.0.10:6642 127.0.0.1:9999
+  '';
+
   # need to build the ovs submodule first
   preConfigure = ''
     pushd ovs
