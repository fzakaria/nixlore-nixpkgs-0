From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] beets: use default pyrate-limiter
Date: Sun, 08 Feb 2026 09:02:59 +0000
Message-ID: <488256.patch.67db96305e11@nixpkgs.nixlore.dev>
In-Reply-To: <488256@nixpkgs.nixlore.dev>
References: <488256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488256/commits/67db96305e11bc9b092107f88708f7db0898ddba
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #493689 .
---
 pkgs/by-name/be/beets/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/be/beets/package.nix b/pkgs/by-name/be/beets/package.nix
index f6f9997bb50f..0d8837e0c0d8 100644
--- a/pkgs/by-name/be/beets/package.nix
+++ b/pkgs/by-name/be/beets/package.nix
@@ -2,12 +2,4 @@
   python3,
 }:
 
-let
-  python = python3.override {
-    self = python3;
-    packageOverrides = self: super: {
-      pyrate-limiter = super.pyrate-limiter_2;
-    };
-  };
-in
-python.pkgs.toPythonApplication python.pkgs.beets
+python3.pkgs.toPythonApplication python3.pkgs.beets
