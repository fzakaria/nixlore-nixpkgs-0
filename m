From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] linux: move `src` unsetting to `makeFlags`
Date: Wed, 07 Oct 2026 01:38:33 +0000
Message-ID: <571141.patch.40371828afbd@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/40371828afbd8eb29b2ccf0c4dcdd4a950d31cdf
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more consistent with how we handle the `modules` variable
and allows for easier reuse.
---
 pkgs/os-specific/linux/kernel/build.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index f7727dc39554..97673a1cd1e2 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -341,6 +341,10 @@ lib.makeOverridable (
       # variable before any Makefiles are read, ensuring that the
       # kernel’s definition creates a new, unexported variable.
       "--eval=undefine modules"
+
+      # unset $src because the build system tries to use it and spams a bunch of warnings
+      # see: https://github.com/torvalds/linux/commit/b1992c3772e69a6fd0e3fc81cd4d2820c8b6eca0
+      "--eval=undefine src"
     ]
     ++ commonMakeFlags;
 
@@ -365,10 +369,6 @@ lib.makeOverridable (
       for i in $(find arch -name install.sh); do
           patchShebangs "$i"
       done
-
-      # unset $src because the build system tries to use it and spams a bunch of warnings
-      # see: https://github.com/torvalds/linux/commit/b1992c3772e69a6fd0e3fc81cd4d2820c8b6eca0
-      unset src
     '';
 
     configurePhase = ''
