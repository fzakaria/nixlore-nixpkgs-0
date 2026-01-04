From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] makeOverridablePythonPackage: allow buildPython* to take fixed-point arguments
Date: Sun, 04 Jan 2026 20:57:30 +0000
Message-ID: <476950.patch.80a316f3fbbc@nixpkgs.nixlore.dev>
In-Reply-To: <476950@nixpkgs.nixlore.dev>
References: <476950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476950/commits/80a316f3fbbc8cd2f7fd622f0f04a17c2f19d63a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb9727a19874b60d85690dc5a4046301328289b1)
---
 .../interpreters/python/python-packages-base.nix            | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index c513561ce6fb..dfb19b651285 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -23,7 +23,11 @@ let
       origArgs:
       let
         result = f origArgs;
-        overrideWith = newArgs: origArgs // lib.toFunction newArgs origArgs;
+        overrideWith =
+          if lib.isFunction origArgs then
+            newArgs: lib.extends (_: lib.toFunction newArgs) origArgs
+          else
+            newArgs: origArgs // lib.toFunction newArgs origArgs;
       in
       if lib.isAttrs result then
         result
