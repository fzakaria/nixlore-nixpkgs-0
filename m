From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagiosPlugins.check_interfaces: fix compiler error
Date: Wed, 11 Nov 2026 18:33:41 +0000
Message-ID: <586846.patch.255c6a15ffe8@nixpkgs.nixlore.dev>
In-Reply-To: <586846@nixpkgs.nixlore.dev>
References: <586846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586846/commits/255c6a15ffe8e304c8b3275db035f88b7507f29d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45629a5c95fdc7b0eb8070b598acae5d9bf3932b)
---
 .../nagios-plugins/check_interfaces/default.nix  | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix
index ce90058b04bf..5d8d929201bf 100644
--- a/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix
@@ -15,9 +15,19 @@ stdenv.mkDerivation rec {
     hash = "sha256-sQ2lee2gxyrl455tumMJ4EbKc8mYEDXl18Wik6daf5Q=";
   };
 
-  buildInputs = [ net-snmp ];
-
-  configureFlags = [ "--libexecdir=${placeholder "out"}/bin" ];
+  buildInputs = [
+    net-snmp
+  ];
+
+  configureFlags = [
+    "CFLAGS=-std=gnu17"
+    "--libexecdir=${placeholder "out"}/bin"
+  ];
+
+  postConfigure = ''
+    substituteInPlace Makefile \
+      --replace-fail "-Werror=declaration-after-statement" ""
+  '';
 
   enableParallelBuilding = true;
 
