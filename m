From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.pyfuse3: limit platforms to Linux
Date: Sat, 07 Mar 2026 02:41:25 +0000
Message-ID: <497429.patch.e422aa3ab42c@nixpkgs.nixlore.dev>
In-Reply-To: <497429@nixpkgs.nixlore.dev>
References: <497429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497429/commits/e422aa3ab42c0b73718bda6bc7186e7d174bce98
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyfuse3 currently depends on some Linux-only headers [1] and does not
build on Darwin. Update meta.platforms to reflect this.

[1]: https://github.com/libfuse/pyfuse3/issues/121
---
 pkgs/development/python-modules/pyfuse3/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyfuse3/default.nix b/pkgs/development/python-modules/pyfuse3/default.nix
index c7b2a766feea..96af3308d5b0 100644
--- a/pkgs/development/python-modules/pyfuse3/default.nix
+++ b/pkgs/development/python-modules/pyfuse3/default.nix
@@ -62,5 +62,6 @@ buildPythonPackage rec {
       dotlambda
     ];
     changelog = "https://github.com/libfuse/pyfuse3/blob/${src.tag}/Changes.rst";
+    platforms = lib.platforms.linux;
   };
 }
