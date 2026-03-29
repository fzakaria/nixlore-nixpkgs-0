From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages: make disabled python packages enable-able via overrides
Date: Sun, 29 Mar 2026 06:07:27 +0000
Message-ID: <504618.patch.a3e9bc552b69@nixpkgs.nixlore.dev>
In-Reply-To: <504618@nixpkgs.nixlore.dev>
References: <504618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504618/commits/a3e9bc552b69c6571f9db84f93b1c28b74f928b8
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/python-packages-base.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 6fbeb7301215..4231b9cb5594 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -157,9 +157,9 @@ let
 
   disabled =
     drv:
-    throw "${
-      removePythonPrefix (drv.pname or drv.name)
-    } not supported for interpreter ${python.executable}";
+    drv.overridePythonAttrs (_: {
+      disabled = true;
+    });
 
   disabledIf = x: drv: if x then disabled drv else drv;
 
