From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Package.dateparser: fix time bomb in test
Date: Fri, 09 Jan 2026 21:04:03 +0000
Message-ID: <478537.patch.776779730154@nixpkgs.nixlore.dev>
In-Reply-To: <478537@nixpkgs.nixlore.dev>
References: <478537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478537/commits/776779730154c5b5c42b6fbe8667b66fad8b6d9c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 32742a36e0a3db95ce32ff51c7e4a95c4def7b2f)
---
 pkgs/development/python-modules/dateparser/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
index 8fc5b19e87a0..4ac352fb05b5 100644
--- a/pkgs/development/python-modules/dateparser/default.nix
+++ b/pkgs/development/python-modules/dateparser/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   python-dateutil,
   pytz,
@@ -35,6 +36,14 @@ buildPythonPackage rec {
     hash = "sha256-cUbY6c0JFzs1oZJOTnMXz3uCah2f50g8/3uWQXtwiGY=";
   };
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/scrapinghub/dateparser/pull/1294
+      url = "https://github.com/scrapinghub/dateparser/commit/6b23348b9367d43bebc9a40b00dda3363eb2acd5.patch";
+      hash = "sha256-LriRbGdYxF51Nwrm7Dp4kivyMikzmhytNQo0txMGsVI=";
+    })
+  ];
+
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
