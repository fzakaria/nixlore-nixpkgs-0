From: "Jo" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skein: use `meta.problems` instead of `lib.traceIf`
Date: Wed, 25 Mar 2026 10:09:44 +0000
Message-ID: <503309.patch.900d87ec963e@nixpkgs.nixlore.dev>
In-Reply-To: <503309@nixpkgs.nixlore.dev>
References: <503309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503309/commits/900d87ec963e99bd7666c00cf0ec9fa84bbf8a7f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skein/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
index fc705bfef2a6..fa0168b0337c 100644
--- a/pkgs/development/python-modules/skein/default.nix
+++ b/pkgs/development/python-modules/skein/default.nix
@@ -77,8 +77,8 @@ buildPythonPackage rec {
       alexbiehl
       illustris
     ];
-    # https://github.com/NixOS/nixpkgs/issues/48663#issuecomment-1083031627
-    # replace with https://github.com/NixOS/nixpkgs/pull/140325 once it is merged
-    broken = lib.traceIf isPy27 "${pname} not supported on ${python.executable}" isPy27;
+    problems = lib.optionalAttrs isPy27 {
+      broken.message = "${pname} not supported on ${python.executable}";
+    };
   };
 }
