From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/47] python3Packages.ipyparallel: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:22 +0000
Message-ID: <481668.patch.71661c928f78@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/71661c928f7836fdaf7e91f224d0294e6e942618
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipyparallel/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ipyparallel/default.nix b/pkgs/development/python-modules/ipyparallel/default.nix
index 7febe8a32ea3..23c79b1faa3b 100644
--- a/pkgs/development/python-modules/ipyparallel/default.nix
+++ b/pkgs/development/python-modules/ipyparallel/default.nix
@@ -4,13 +4,11 @@
   decorator,
   fetchPypi,
   hatchling,
-  importlib-metadata,
   ipykernel,
   ipython,
   jupyter-client,
   psutil,
   python-dateutil,
-  pythonOlder,
   pyzmq,
   tornado,
   tqdm,
@@ -48,8 +46,7 @@ buildPythonPackage rec {
     tornado
     tqdm
     traitlets
-  ]
-  ++ lib.optional (pythonOlder "3.10") importlib-metadata;
+  ];
 
   # Requires access to cluster
   doCheck = false;
