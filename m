From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-semantic-interfaces: fix build
Date: Tue, 18 Aug 2026 00:13:30 +0000
Message-ID: <553755.patch.8a628f9b59ee@nixpkgs.nixlore.dev>
In-Reply-To: <553755@nixpkgs.nixlore.dev>
References: <553755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553755/commits/8a628f9b59ee58a5fc4a9cd7a2ffcf5440a6186e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/dbt-semantic-interfaces/default.nix       | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix b/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
index fa3dd4773342..0c9ea7040cce 100644
--- a/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
+++ b/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
@@ -33,7 +33,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-LA5GvSm8M15NOG6f2f/gXplqburO+SpAzMZr178jx9k=";
   };
 
-  pythonRelaxDeps = [ "importlib-metadata" ];
+  pythonRelaxDeps = [
+    "importlib-metadata"
+    "more-itertools"
+  ];
 
   build-system = [
     hatchling
