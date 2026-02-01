From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.moviepy: remove unnecessary dependencies
Date: Sun, 01 Feb 2026 08:56:33 +0000
Message-ID: <485871.patch.ee9c3dec08a8@nixpkgs.nixlore.dev>
In-Reply-To: <485871@nixpkgs.nixlore.dev>
References: <485871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485871/commits/ee9c3dec08a8d49001b1adcc7c3a86a624253588
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/moviepy/default.nix        | 20 +------------------
 1 file changed, 1 insertion(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/moviepy/default.nix b/pkgs/development/python-modules/moviepy/default.nix
index 1c1977195699..419cec28e2e5 100644
--- a/pkgs/development/python-modules/moviepy/default.nix
+++ b/pkgs/development/python-modules/moviepy/default.nix
@@ -17,13 +17,6 @@
   requests,
   tqdm,
 
-  # optional-dependencies
-  matplotlib,
-  scikit-image,
-  scikit-learn,
-  scipy,
-  yt-dlp,
-
   # tests
   pytest-timeout,
   pytestCheckHook,
@@ -56,21 +49,10 @@ buildPythonPackage rec {
     tqdm
   ];
 
-  optional-dependencies = {
-    optionals = [
-      matplotlib
-      scikit-image
-      scikit-learn
-      scipy
-      yt-dlp
-    ];
-  };
-
   nativeCheckInputs = [
     pytest-timeout
     pytestCheckHook
-  ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ];
 
   # See https://github.com/NixOS/nixpkgs/issues/381908 and https://github.com/NixOS/nixpkgs/issues/385450.
   pytestFlags = [ "--timeout=600" ];
