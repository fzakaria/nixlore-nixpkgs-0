From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.flask-wtf: Mark as broken for wtforms below 3.3.0
Date: Sat, 05 Dec 2026 14:30:48 +0000
Message-ID: <597949.patch.5a3ce2535bdc@nixpkgs.nixlore.dev>
In-Reply-To: <597949@nixpkgs.nixlore.dev>
References: <597949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597949/commits/5a3ce2535bdc3beade21d50e43f76c0e38137532
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98c11952aecda88e5865a7112b7b4a52a10d6bff)
---
 pkgs/development/python-modules/flask-wtf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/flask-wtf/default.nix b/pkgs/development/python-modules/flask-wtf/default.nix
index b3875c6cbb67..d6912df3ed64 100644
--- a/pkgs/development/python-modules/flask-wtf/default.nix
+++ b/pkgs/development/python-modules/flask-wtf/default.nix
@@ -50,5 +50,6 @@ buildPythonPackage rec {
     ];
     homepage = "https://github.com/pallets-eco/flask-wtf/";
     changelog = "https://github.com/pallets-eco/flask-wtf/releases/tag/v${version}";
+    broken = lib.versionOlder wtforms.version "3.3.0";
   };
 }
