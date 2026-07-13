From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pandantic: unbreak by pythonRelaxDeps'ing pandas
Date: Mon, 13 Jul 2026 15:07:35 +0000
Message-ID: <541490.patch.12285ee7f8bd@nixpkgs.nixlore.dev>
In-Reply-To: <541490@nixpkgs.nixlore.dev>
References: <541490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541490/commits/12285ee7f8bd1b6b00edd58becb63c807fdca462
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wesselhuising/pandantic/issues/44
---
 pkgs/development/python-modules/pandantic/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pandantic/default.nix b/pkgs/development/python-modules/pandantic/default.nix
index f8e920322460..b9fd82d1e6c3 100644
--- a/pkgs/development/python-modules/pandantic/default.nix
+++ b/pkgs/development/python-modules/pandantic/default.nix
@@ -24,6 +24,12 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [
+    # https://github.com/wesselhuising/pandantic/issues/44
+    "pandas"
+    "pandas-stubs"
+  ];
+
   dependencies = [
     multiprocess
     pandas
