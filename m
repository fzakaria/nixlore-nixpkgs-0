From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zcbor: mark as broken
Date: Sun, 15 Nov 2026 18:10:28 +0000
Message-ID: <588688.patch.3e8f24dc8258@nixpkgs.nixlore.dev>
In-Reply-To: <588688@nixpkgs.nixlore.dev>
References: <588688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588688/commits/3e8f24dc82585787e2d00c6a1faffdc5711d5215
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zcbor/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/zcbor/default.nix b/pkgs/development/python-modules/zcbor/default.nix
index 95cc1764786d..75c53c427f4b 100644
--- a/pkgs/development/python-modules/zcbor/default.nix
+++ b/pkgs/development/python-modules/zcbor/default.nix
@@ -33,6 +33,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "zcbor" ];
 
   meta = {
+    # upstream requires cbor<6.0.0
+    # patch is unreleased and doesn't apply to 0.9.2
+    # https://github.com/nordicsemi/zcbor/issues/667
+    broken = true;
     description = "Low footprint CBOR library in the C language (C++ compatible), tailored for use in microcontrollers";
     mainProgram = "zcbor";
     homepage = "https://pypi.org/project/zcbor/";
