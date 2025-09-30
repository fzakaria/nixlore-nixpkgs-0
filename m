From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] cygwin-dll-link: link DLLs in /lib/ by default
Date: Tue, 30 Sep 2025 16:24:27 +0000
Message-ID: <447520.patch.6cb420140d08@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/6cb420140d0880c0074882d4532520e890904c38
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/cygwin-dll-link.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
index 221f71a62809..447d79461cdb 100644
--- a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
+++ b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
@@ -73,7 +73,7 @@ linkDLLs() {
 
     # Iterate over any DLL that we depend on.
     local target
-    for target in {bin,libexec}/**/*.{exe,dll}; do
+    for target in {bin,lib,libexec}/**/*.{exe,dll}; do
       [[ ! -f "$target" || ! -x "$target" ]] ||
         _linkDeps "$target" "$(dirname "$target")" "1"
     done
