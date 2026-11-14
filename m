From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.flask-wtf: Mark as broken for wtforms below 3.3.0
Date: Sat, 14 Nov 2026 23:01:32 +0000
Message-ID: <588387.patch.98c11952aecd@nixpkgs.nixlore.dev>
In-Reply-To: <588387@nixpkgs.nixlore.dev>
References: <588387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588387/commits/98c11952aecda88e5865a7112b7b4a52a10d6bff
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
