From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.harlequin-postgres: fix build
Date: Mon, 23 Mar 2026 05:53:45 +0000
Message-ID: <502418.patch.9d497d7c855d@nixpkgs.nixlore.dev>
In-Reply-To: <502418@nixpkgs.nixlore.dev>
References: <502418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502418/commits/9d497d7c855d2e2253dfb3a19746d4671695003e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/harlequin-postgres/default.nix            | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/harlequin-postgres/default.nix b/pkgs/development/python-modules/harlequin-postgres/default.nix
index bcc9f7c9a811..df86761b13a2 100644
--- a/pkgs/development/python-modules/harlequin-postgres/default.nix
+++ b/pkgs/development/python-modules/harlequin-postgres/default.nix
@@ -4,6 +4,8 @@
   fetchPypi,
   hatchling,
   psycopg,
+  duckdb,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -24,7 +26,8 @@ buildPythonPackage rec {
   dependencies = [
     psycopg
     psycopg.pool
-  ];
+  ]
+  ++ lib.optional (pythonAtLeast "3.14") duckdb;
 
   # To prevent circular dependency
   # as harlequin-postgres requires harlequin which requires harlequin-postgres
