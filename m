From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.dataset: only mark broken with sqlalchemy >= 2.0.0
Date: Tue, 06 Jan 2026 21:52:03 +0000
Message-ID: <477562.patch.1c5f9b969d6e@nixpkgs.nixlore.dev>
In-Reply-To: <477562@nixpkgs.nixlore.dev>
References: <477562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477562/commits/1c5f9b969d6ee4c8df1589f66fa43883cd5c22ef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dataset/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dataset/default.nix b/pkgs/development/python-modules/dataset/default.nix
index 3ea9f4ab61d8..2f1f2cb105cf 100644
--- a/pkgs/development/python-modules/dataset/default.nix
+++ b/pkgs/development/python-modules/dataset/default.nix
@@ -45,6 +45,6 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ xfnw ];
     # SQLAlchemy >= 2.0.0 is unsupported
     # https://github.com/pudo/dataset/issues/411
-    broken = true;
+    broken = lib.versionAtLeast sqlalchemy.version "2.0.0";
   };
 }
