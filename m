From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.striprtf: unpin hatchling
Date: Thu, 05 Nov 2026 00:36:26 +0000
Message-ID: <583395.patch.3f7d9a82e0b3@nixpkgs.nixlore.dev>
In-Reply-To: <583395@nixpkgs.nixlore.dev>
References: <583395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583395/commits/3f7d9a82e0b3ec2eb1ca06b65b35a0ee2ca0616c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/striprtf/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/striprtf/default.nix b/pkgs/development/python-modules/striprtf/default.nix
index e42c5728499c..9dabd8e605e7 100644
--- a/pkgs/development/python-modules/striprtf/default.nix
+++ b/pkgs/development/python-modules/striprtf/default.nix
@@ -15,6 +15,11 @@ buildPythonPackage rec {
     hash = "sha256-wtPZ/zEY322rVYZ18Qox/4u5mawfiSHwDG3J6hmWHxg=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'hatchling>=1.21.0,<1.32' hatchling
+  '';
+
   build-system = [ hatchling ];
 
   pythonImportsCheck = [ "striprtf" ];
