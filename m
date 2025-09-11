From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] expliot: update overrides
Date: Thu, 11 Sep 2025 21:32:56 +0000
Message-ID: <442199.patch.cde8ed4c216e@nixpkgs.nixlore.dev>
In-Reply-To: <442199@nixpkgs.nixlore.dev>
References: <442199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442199/commits/cde8ed4c216e9b59eb05fb06ae40de3297533d50
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expliot/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/ex/expliot/package.nix b/pkgs/by-name/ex/expliot/package.nix
index e1d295183ec7..ca03735602ec 100644
--- a/pkgs/by-name/ex/expliot/package.nix
+++ b/pkgs/by-name/ex/expliot/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchFromGitHub,
   fetchFromGitLab,
   python3,
 }:
@@ -14,6 +15,21 @@ let
           inherit version;
           hash = "sha256-cBqMmXXEq8ReXROQarFJ+Vn4EoaRBjRzI6P4msDoKmI=";
         };
+        dependencies = oldAttrs.dependencies ++ [
+          python3.pkgs.attrs
+          python3.pkgs.colorama
+        ];
+        doCheck = false;
+      });
+
+      paho-mqtt = super.paho-mqtt.overridePythonAttrs (oldAttrs: rec {
+        version = "1.6.1";
+        src = fetchFromGitHub {
+          inherit (oldAttrs.src) owner repo;
+          tag = "v${version}";
+          hash = "sha256-9nH6xROVpmI+iTKXfwv2Ar1PAmWbEunI3HO0pZyK6Rg=";
+        };
+        build-system = with self; [ setuptools ];
         doCheck = false;
       });
     };
