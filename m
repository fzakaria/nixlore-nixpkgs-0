From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] couchdb3: switch to beamMinimalPackages.erlang
Date: Mon, 18 Aug 2025 03:27:28 +0000
Message-ID: <434630.patch.e6dbca3b25f5@nixpkgs.nixlore.dev>
In-Reply-To: <434630@nixpkgs.nixlore.dev>
References: <434630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434630/commits/e6dbca3b25f5218036aa17f39a1171c7253a1899
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This heavily reduces the closure size, because the regular BEAM package
includes many graphical libraries that are not needed for couchdb. This
reduces the closure size by over 1Gib in total, to about 350Mib instead
of 1.4Gib, which is a great improvement in non-graphical server
environments where couchdb is likely to be running.

(cherry picked from commit f31b4450df40031919ce48178ed7a12e1cadf68d)
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a479a40339a..9514d6979eda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10357,7 +10357,9 @@ with pkgs;
 
   clickhouse-cli = with python3Packages; toPythonApplication clickhouse-cli;
 
-  couchdb3 = callPackage ../servers/http/couchdb/3.nix { };
+  couchdb3 = callPackage ../servers/http/couchdb/3.nix {
+    erlang = beamMinimalPackages.erlang;
+  };
 
   dcnnt = python3Packages.callPackage ../servers/dcnnt { };
 
