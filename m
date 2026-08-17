From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] octodns-providers.cloudflare: ignore DeprecationWarning in tests
Date: Mon, 17 Aug 2026 03:09:33 +0000
Message-ID: <553509.patch.400ad4fc53b0@nixpkgs.nixlore.dev>
In-Reply-To: <553509@nixpkgs.nixlore.dev>
References: <553509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553509/commits/400ad4fc53b0e8c3c16f4a45fee77582b53f9a74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/providers/cloudflare/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/oc/octodns/providers/cloudflare/package.nix b/pkgs/by-name/oc/octodns/providers/cloudflare/package.nix
index c310ae3950bb..43a977198b6c 100644
--- a/pkgs/by-name/oc/octodns/providers/cloudflare/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/cloudflare/package.nix
@@ -37,6 +37,12 @@ buildPythonPackage rec {
     requests-mock
   ];
 
+  pytestFlags = [
+    # Ignore octoDNS deprecation warnings
+    "-W"
+    "ignore::DeprecationWarning"
+  ];
+
   meta = {
     description = "Cloudflare API provider for octoDNS";
     homepage = "https://github.com/octodns/octodns-cloudflare/";
