From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-youtube: skip failing tests
Date: Tue, 25 Aug 2026 05:51:11 +0000
Message-ID: <556318.patch.b0de0d81af99@nixpkgs.nixlore.dev>
In-Reply-To: <556318@nixpkgs.nixlore.dev>
References: <556318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556318/commits/b0de0d81af996901aecbc6a6d3492d32ab4243c5
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-youtube/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python-youtube/default.nix b/pkgs/development/python-modules/python-youtube/default.nix
index 2f5c72a2185b..5bab4a15a1a0 100644
--- a/pkgs/development/python-modules/python-youtube/default.nix
+++ b/pkgs/development/python-modules/python-youtube/default.nix
@@ -45,6 +45,11 @@ buildPythonPackage rec {
     pytest-cov-stub
   ];
 
+  disabledTests = [
+    # This test try to make request to the internet
+    "test_parse_response"
+  ];
+
   meta = {
     description = "Simple Python wrapper around for YouTube Data API";
     homepage = "https://github.com/sns-sdks/python-youtube";
