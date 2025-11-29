From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-filer: depends on easy-thumbnails[svg]
Date: Sat, 29 Nov 2025 19:46:03 +0000
Message-ID: <466353.patch.2baf55a0c5b9@nixpkgs.nixlore.dev>
In-Reply-To: <466353@nixpkgs.nixlore.dev>
References: <466353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466353/commits/2baf55a0c5b9c06548ca232cd434b9b4fe3b9641
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-filer/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-filer/default.nix b/pkgs/development/python-modules/django-filer/default.nix
index 84ce11b3b5f1..adf4a2c057b9 100644
--- a/pkgs/development/python-modules/django-filer/default.nix
+++ b/pkgs/development/python-modules/django-filer/default.nix
@@ -34,7 +34,8 @@ buildPythonPackage rec {
     django
     django-polymorphic
     easy-thumbnails
-  ];
+  ]
+  ++ easy-thumbnails.optional-dependencies.svg;
 
   optional-dependencies = {
     heif = [ pillow-heif ];
