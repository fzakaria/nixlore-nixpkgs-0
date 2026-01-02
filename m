From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] cygwin-dll-link: include /lib/ when searching for PEs
Date: Fri, 02 Jan 2026 17:03:23 +0000
Message-ID: <476301.patch.0beb3436f015@nixpkgs.nixlore.dev>
In-Reply-To: <476301@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301/commits/0beb3436f0156f57fe3e892d7f900b098e2e1981
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh b/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
index 49cbde49174c..2fddfc349b94 100644
--- a/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
+++ b/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
@@ -72,7 +72,7 @@ linkDLLs() {
 
     # Iterate over any DLL that we depend on.
     local target
-    for target in {bin,libexec}/**/*.{exe,dll}; do
+    for target in {bin,lib,libexec}/**/*.{exe,dll}; do
       [[ ! -f "$target" || ! -x "$target" ]] ||
         _linkDeps "$target" "$(dirname "$target")" "1"
     done
