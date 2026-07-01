From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numbagg: unbreak with pandas 3.0
Date: Wed, 01 Jul 2026 19:13:33 +0000
Message-ID: <537543.patch.9af198a62feb@nixpkgs.nixlore.dev>
In-Reply-To: <537543@nixpkgs.nixlore.dev>
References: <537543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537543/commits/9af198a62febc8db3610b434b78fb2f6de552b0d
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numbagg/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/numbagg/default.nix b/pkgs/development/python-modules/numbagg/default.nix
index 38d47436b392..68187a35dfc1 100644
--- a/pkgs/development/python-modules/numbagg/default.nix
+++ b/pkgs/development/python-modules/numbagg/default.nix
@@ -56,6 +56,12 @@ buildPythonPackage rec {
 
   pytestFlags = [ "--benchmark-disable" ];
 
+  disabledTests = [
+    # Uses outdated pandas API as an oracle
+    "nanargmin"
+    "nanargmax"
+  ];
+
   meta = {
     description = "Fast N-dimensional aggregation functions with Numba";
     homepage = "https://github.com/numbagg/numbagg";
