From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/50] python3Packages.mxnet: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 21:40:22 +0000
Message-ID: <492257.patch.4e520929aec3@nixpkgs.nixlore.dev>
In-Reply-To: <492257@nixpkgs.nixlore.dev>
References: <492257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492257/commits/4e520929aec360e3fb958dcd6894a66c1da1f00c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mxnet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mxnet/default.nix b/pkgs/development/python-modules/mxnet/default.nix
index b42ba43501fe..5dcd11a257dd 100644
--- a/pkgs/development/python-modules/mxnet/default.nix
+++ b/pkgs/development/python-modules/mxnet/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage {
     "numpy"
   ];
 
-  LD_LIBRARY_PATH = lib.makeLibraryPath [ pkgs.mxnet ];
+  env.LD_LIBRARY_PATH = toString (lib.makeLibraryPath [ pkgs.mxnet ]);
 
   postPatch = ''
     # Required to support numpy >=1.24 where np.bool is removed in favor of just bool
