From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] octodns-providers.powerdns: ignore DeprecationWarning in tests
Date: Mon, 17 Aug 2026 03:09:35 +0000
Message-ID: <553509.patch.b43fbc1523dc@nixpkgs.nixlore.dev>
In-Reply-To: <553509@nixpkgs.nixlore.dev>
References: <553509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553509/commits/b43fbc1523dce8bce49d75b699595c687cbc314c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/providers/powerdns/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/oc/octodns/providers/powerdns/package.nix b/pkgs/by-name/oc/octodns/providers/powerdns/package.nix
index 8505e9af995e..1945867b6164 100644
--- a/pkgs/by-name/oc/octodns/providers/powerdns/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/powerdns/package.nix
@@ -39,6 +39,12 @@ buildPythonPackage rec {
     requests-mock
   ];
 
+  pytestFlags = [
+    # Ignore octoDNS deprecation warnings
+    "-W"
+    "ignore::DeprecationWarning"
+  ];
+
   meta = {
     description = "PowerDNS API provider for octoDNS";
     homepage = "https://github.com/octodns/octodns-powerdns/";
