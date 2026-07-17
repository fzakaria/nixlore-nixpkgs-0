From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.clickhouse-driver: migrate to pyproject
Date: Fri, 17 Jul 2026 09:41:43 +0000
Message-ID: <542888.patch.807388a21d33@nixpkgs.nixlore.dev>
In-Reply-To: <542888@nixpkgs.nixlore.dev>
References: <542888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542888/commits/807388a21d33d0b4cedf0c86ca83c9209825eec6
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clickhouse-driver/default.nix         | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/clickhouse-driver/default.nix b/pkgs/development/python-modules/clickhouse-driver/default.nix
index d19aac86de6f..f625c0989d9d 100644
--- a/pkgs/development/python-modules/clickhouse-driver/default.nix
+++ b/pkgs/development/python-modules/clickhouse-driver/default.nix
@@ -18,7 +18,7 @@
 buildPythonPackage rec {
   pname = "clickhouse-driver";
   version = "0.2.10";
-  format = "setuptools";
+  pyproject = true;
 
   # pypi source doesn't contain tests
   src = fetchFromGitHub {
@@ -28,12 +28,15 @@ buildPythonPackage rec {
     hash = "sha256-veFkmXAp8b6/Npt7f1EhMfM9OKlLugKtlXS+zMHWAro=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   nativeBuildInputs = [
     cython
-    setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     clickhouse-cityhash
     lz4
     pytz
