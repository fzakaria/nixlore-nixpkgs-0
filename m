From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pandera: enabel __darwinAllowLocalNetworking to fix tests on darwin
Date: Sun, 06 Sep 2026 19:30:07 +0000
Message-ID: <560652.patch.698819acad58@nixpkgs.nixlore.dev>
In-Reply-To: <560652@nixpkgs.nixlore.dev>
References: <560652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560652/commits/698819acad58d1cc4a0c07836f223c460c0d6ed5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandera/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pandera/default.nix b/pkgs/development/python-modules/pandera/default.nix
index e130e0b03d05..1d9b980f071b 100644
--- a/pkgs/development/python-modules/pandera/default.nix
+++ b/pkgs/development/python-modules/pandera/default.nix
@@ -181,6 +181,8 @@ buildPythonPackage (finalAttrs: {
     "pandera.engines"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Light-weight, flexible, and expressive statistical data testing library";
     homepage = "https://pandera.readthedocs.io";
