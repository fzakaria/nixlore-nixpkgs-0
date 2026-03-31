From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] octodns-providers.gandi: fix build
Date: Tue, 31 Mar 2026 02:32:06 +0000
Message-ID: <505165.patch.9049a2e3e0f2@nixpkgs.nixlore.dev>
In-Reply-To: <505165@nixpkgs.nixlore.dev>
References: <505165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505165/commits/9049a2e3e0f29729dafa2ea80c4e52d938b138a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/providers/gandi/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/oc/octodns/providers/gandi/package.nix b/pkgs/by-name/oc/octodns/providers/gandi/package.nix
index 98d8da2691b5..f35e3c615a43 100644
--- a/pkgs/by-name/oc/octodns/providers/gandi/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/gandi/package.nix
@@ -37,6 +37,12 @@ buildPythonPackage rec {
     requests-mock
   ];
 
+  pytestFlags = [
+    # Ignore octoDNS 2.0 deprecation warnings
+    "-W"
+    "ignore::DeprecationWarning"
+  ];
+
   meta = {
     description = "Gandi v5 API provider for octoDNS";
     homepage = "https://github.com/octodns/octodns-gandi";
