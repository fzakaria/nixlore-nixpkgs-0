From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] python3Packages.cadwyn: disable for Python 3.14
Date: Sun, 17 Aug 2025 11:42:13 +0000
Message-ID: <434461.patch.d47876cf52e4@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461/commits/d47876cf52e446e9ac4eadc20900ce9b7ce28bd4
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cadwyn/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/cadwyn/default.nix b/pkgs/development/python-modules/cadwyn/default.nix
index 0049172411ce..34fc2f74030e 100644
--- a/pkgs/development/python-modules/cadwyn/default.nix
+++ b/pkgs/development/python-modules/cadwyn/default.nix
@@ -22,6 +22,7 @@
   svcs,
   typer,
   uvicorn,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -36,6 +37,8 @@ buildPythonPackage rec {
     hash = "sha256-VVi79c/Y1mu520H/7gy9lGdBIVuKsYedU49P501NQao=";
   };
 
+  disabled = pythonAtLeast "3.14";
+
   build-system = [ hatchling ];
 
   dependencies = [
