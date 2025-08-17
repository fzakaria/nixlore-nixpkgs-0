From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] apache-airflow: expose enabledProviders
Date: Sun, 17 Aug 2025 11:42:15 +0000
Message-ID: <434461.patch.69d641f2e161@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461/commits/69d641f2e161fb7ecafa4200a9d06c3fc5000044
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how these were supposed to be enabled, without exposing them on
the package interface itself.
---
 pkgs/by-name/ap/apache-airflow/package.nix        | 5 ++++-
 pkgs/by-name/ap/apache-airflow/python-package.nix | 3 +--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index 7e8e9065b3ff..f8d5ee6ab778 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -3,6 +3,9 @@
   fetchpatch,
   fetchPypi,
   python3,
+
+  # Extra airflow providers to enable
+  enabledProviders ? [ ],
 }:
 
 let
@@ -34,7 +37,7 @@ let
             pretend
           ];
       });
-      apache-airflow = pySelf.callPackage ./python-package.nix { };
+      apache-airflow = pySelf.callPackage ./python-package.nix { inherit enabledProviders; };
     };
   };
 in
diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index 9d71376a95a3..a83ccef41919 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -83,8 +83,7 @@
   universal-pathlib,
   uuid6,
 
-  # Extra airflow providers to enable
-  enabledProviders ? [ ],
+  enabledProviders,
 }:
 let
   version = "3.1.0";
