From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdns: fix configure with cmake 4
Date: Wed, 08 Oct 2025 10:52:26 +0000
Message-ID: <449867.patch.125042abedf8@nixpkgs.nixlore.dev>
In-Reply-To: <449867@nixpkgs.nixlore.dev>
References: <449867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449867/commits/125042abedf8b78b3e02546ac10ee7638d14944e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdns/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/md/mdns/package.nix b/pkgs/by-name/md/mdns/package.nix
index d2d47f574a8c..9bc9505c2366 100644
--- a/pkgs/by-name/md/mdns/package.nix
+++ b/pkgs/by-name/md/mdns/package.nix
@@ -20,6 +20,11 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
+  cmakeFlags = [
+    # Fix configure with cmake4
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
+  ];
+
   meta = with lib; {
     description = "Public domain mDNS/DNS-SD library in C";
     homepage = "https://github.com/mjansson/mdns";
