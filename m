From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseaudio-dlna: remove unused zeroconf.nix
Date: Thu, 24 Jul 2025 14:01:37 +0000
Message-ID: <428064.patch.498bcc55f17e@nixpkgs.nixlore.dev>
In-Reply-To: <428064@nixpkgs.nixlore.dev>
References: <428064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428064/commits/498bcc55f17eeea211511e9b1a2fea9c98ebfb93
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulseaudio-dlna/zeroconf.nix | 37 --------------------
 1 file changed, 37 deletions(-)
 delete mode 100644 pkgs/by-name/pu/pulseaudio-dlna/zeroconf.nix

diff --git a/pkgs/by-name/pu/pulseaudio-dlna/zeroconf.nix b/pkgs/by-name/pu/pulseaudio-dlna/zeroconf.nix
deleted file mode 100644
index 3b1224546e36..000000000000
--- a/pkgs/by-name/pu/pulseaudio-dlna/zeroconf.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  ifaddr,
-  typing,
-  pythonOlder,
-  netifaces,
-  six,
-  enum-compat,
-}:
-
-buildPythonPackage rec {
-  pname = "zeroconf";
-  version = "0.19.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0ykzg730n915qbrq9bn5pn06bv6rb5zawal4sqjyfnjjm66snkj3";
-  };
-
-  propagatedBuildInputs = [
-    netifaces
-    six
-    enum-compat
-    ifaddr
-  ]
-  ++ lib.optionals (pythonOlder "3.5") [ typing ];
-
-  meta = with lib; {
-    description = "Pure python implementation of multicast DNS service discovery";
-    homepage = "https://github.com/jstasiak/python-zeroconf";
-    license = licenses.lgpl21;
-    maintainers = [ ];
-  };
-}
