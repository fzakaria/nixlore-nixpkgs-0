From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pylama: mark broken
Date: Sun, 12 Jul 2026 19:50:46 +0000
Message-ID: <541165.patch.2d709028b7de@nixpkgs.nixlore.dev>
In-Reply-To: <541165@nixpkgs.nixlore.dev>
References: <541165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541165/commits/2d709028b7dedabc999bc1a991f922213dfe284b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylama/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pylama/default.nix b/pkgs/development/python-modules/pylama/default.nix
index ed1a787eb7a1..7ebce3a0e8ab 100644
--- a/pkgs/development/python-modules/pylama/default.nix
+++ b/pkgs/development/python-modules/pylama/default.nix
@@ -73,6 +73,8 @@ let
     };
 
     meta = {
+      # https://github.com/klen/pylama/issues/249
+      broken = lib.versionAtLeast setuptools.version "82";
       description = "Code audit tool for python";
       mainProgram = "pylama";
       homepage = "https://github.com/klen/pylama";
