From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] octodns-providers.bind: ignore DeprecationWarning in tests
Date: Mon, 17 Aug 2026 03:09:32 +0000
Message-ID: <553509.patch.357f997a7ffb@nixpkgs.nixlore.dev>
In-Reply-To: <553509@nixpkgs.nixlore.dev>
References: <553509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553509/commits/357f997a7ffbcef9df53406d98ca81391d500a66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/providers/bind/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/oc/octodns/providers/bind/package.nix b/pkgs/by-name/oc/octodns/providers/bind/package.nix
index fe4dc2da06a4..92b458166aa7 100644
--- a/pkgs/by-name/oc/octodns/providers/bind/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/bind/package.nix
@@ -47,6 +47,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pytestFlags = [
+    # Ignore octoDNS deprecation warnings
+    "-W"
+    "ignore::DeprecationWarning"
+  ];
+
   meta = {
     description = "RFC compliant (Bind9) provider for octoDNS";
     homepage = "https://github.com/octodns/octodns-bind";
