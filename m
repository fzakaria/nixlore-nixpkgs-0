From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 98/99] python3Packages.rmrl: add updateScript
Date: Tue, 23 Sep 2025 10:23:40 +0000
Message-ID: <445493.patch.c81980a1b606@nixpkgs.nixlore.dev>
In-Reply-To: <445493@nixpkgs.nixlore.dev>
References: <445493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445493/commits/c81980a1b6067634d96376189519fdc001144419
X-GitHub-Login: edejong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rmrl/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/rmrl/default.nix b/pkgs/development/python-modules/rmrl/default.nix
index 25ab4201ffbf..734e826359bf 100644
--- a/pkgs/development/python-modules/rmrl/default.nix
+++ b/pkgs/development/python-modules/rmrl/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+  unstableGitUpdater,
   poetry-core,
   pdfrw,
   reportlab,
@@ -51,6 +52,8 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "rmrl" ];
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Render reMarkable documents to PDF";
     homepage = "https://github.com/benneti/rmrl";
