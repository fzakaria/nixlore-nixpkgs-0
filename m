From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.greek-accentuation: migrate to pyproject
Date: Mon, 20 Jul 2026 15:16:31 +0000
Message-ID: <543888.patch.b75c2d3c4843@nixpkgs.nixlore.dev>
In-Reply-To: <543888@nixpkgs.nixlore.dev>
References: <543888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543888/commits/b75c2d3c4843d1c9a6eb1026a2d4fb26546d2acb
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/greek-accentuation/default.nix            | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/greek-accentuation/default.nix b/pkgs/development/python-modules/greek-accentuation/default.nix
index b42d5ef270b6..82211721621c 100644
--- a/pkgs/development/python-modules/greek-accentuation/default.nix
+++ b/pkgs/development/python-modules/greek-accentuation/default.nix
@@ -2,15 +2,18 @@
   buildPythonPackage,
   lib,
   fetchPypi,
+  setuptools,
 }:
 buildPythonPackage rec {
   pname = "greek-accentuation";
   version = "1.2.0";
-  format = "setuptools";
+  pyproject = true;
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-l2HZXdqlLubvy2bWhhZVYGMpF0DXVKTDFehkcGF5xdk=";
   };
+
+  build-system = [ setuptools ];
   meta = {
     description = "Python 3 library for accenting (and analyzing the accentuation of) Ancient Greek words";
     homepage = "https://github.com/jtauber/greek-accentuation";
