From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python3Packages.requests-oauthlib: disable failing test
Date: Tue, 05 Aug 2025 02:52:50 +0000
Message-ID: <431074.patch.87dfd9b45260@nixpkgs.nixlore.dev>
In-Reply-To: <431074@nixpkgs.nixlore.dev>
References: <431074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431074/commits/87dfd9b45260b101f67ec004aac60293ae939534
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/requests-oauthlib/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/requests-oauthlib/default.nix b/pkgs/development/python-modules/requests-oauthlib/default.nix
index 27b2ae885573..2cb1259f9315 100644
--- a/pkgs/development/python-modules/requests-oauthlib/default.nix
+++ b/pkgs/development/python-modules/requests-oauthlib/default.nix
@@ -30,11 +30,13 @@ buildPythonPackage rec {
     requests-mock
   ];
 
-  # Exclude tests which require network access
   disabledTests = [
+    # Exclude tests which require network access
     "testCanPostBinaryData"
     "test_content_type_override"
     "test_url_is_native_str"
+    # too narrow time comparison
+    "test_fetch_access_token"
   ];
 
   # Requires selenium and chrome
