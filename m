From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagiosPlugins.check_interfaces: fix compiler error
Date: Mon, 20 Jul 2026 17:40:56 +0000
Message-ID: <543918.patch.45629a5c95fd@nixpkgs.nixlore.dev>
In-Reply-To: <543918@nixpkgs.nixlore.dev>
References: <543918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543918/commits/45629a5c95fdc7b0eb8070b598acae5d9bf3932b
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nagios-plugins/check_interfaces/default.nix  | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix
index 87545ed5846a..6931ac01204f 100644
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
 
