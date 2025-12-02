From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] accuweather: make maintainer field explicit
Date: Tue, 02 Dec 2025 14:39:22 +0000
Message-ID: <467146.patch.1281ad3b3631@nixpkgs.nixlore.dev>
In-Reply-To: <467146@nixpkgs.nixlore.dev>
References: <467146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467146/commits/1281ad3b36316312f449396320b6b9eff719c0f2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/accuweather/package.nix | 2 +-
 pkgs/top-level/python-packages.nix      | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ac/accuweather/package.nix b/pkgs/by-name/ac/accuweather/package.nix
index 836cb4bfe061..113ba6bfcb60 100644
--- a/pkgs/by-name/ac/accuweather/package.nix
+++ b/pkgs/by-name/ac/accuweather/package.nix
@@ -40,6 +40,6 @@ python3Packages.buildPythonPackage rec {
     homepage = "https://github.com/bieniu/accuweather";
     changelog = "https://github.com/bieniu/accuweather/releases/tag/${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jamiemagee ];
+    maintainers = [ lib.maintainers.jamiemagee ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6a7a204b327..65a85569a30e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -47,6 +47,8 @@ self: super: with self; {
 
   accupy = callPackage ../development/python-modules/accupy { };
 
+  accuweather = callPackage ../by-name/ac/accuweather/package.nix { };
+
   acme = callPackage ../development/python-modules/acme { };
 
   acme-tiny = callPackage ../development/python-modules/acme-tiny { };
