From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/65] python3Packages.anywidget: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:19 +0000
Message-ID: <481065.patch.3b27e8bb54c1@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/3b27e8bb54c18b212f16b15164ad9cdac402a447
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anywidget/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/anywidget/default.nix b/pkgs/development/python-modules/anywidget/default.nix
index e7954e34f841..9f94e0787eec 100644
--- a/pkgs/development/python-modules/anywidget/default.nix
+++ b/pkgs/development/python-modules/anywidget/default.nix
@@ -4,10 +4,8 @@
   fetchPypi,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
-  pythonOlder,
   hatch-jupyter-builder,
   hatchling,
-  importlib-metadata,
   ipykernel,
   ipywidgets,
   psygnal,
@@ -43,8 +41,7 @@ buildPythonPackage rec {
     ipywidgets
     psygnal
     typing-extensions
-  ]
-  ++ lib.optional (pythonOlder "3.8") importlib-metadata;
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
