From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] makeModulesClosure: Improve error message for empty output
Date: Sat, 23 Aug 2025 22:41:57 +0000
Message-ID: <436304.patch.477f10b6c03a@nixpkgs.nixlore.dev>
In-Reply-To: <436304@nixpkgs.nixlore.dev>
References: <436304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436304/commits/477f10b6c03a00f02e4f7a5d871694a41aed9082
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Samuel Dionne-Riel <samuel@dionne-riel.com>
---
 pkgs/build-support/kernel/modules-closure.sh | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index f99f0e1b79b7..38654d6769eb 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -6,8 +6,16 @@ if ! test -d "$kernel/lib/modules"; then
         mkdir -p "$out"
         exit 0
     else
-        echo "Required modules: $rootModules"
-        echo "Can not derive a closure of kernel modules because no modules were provided."
+        (
+        echo "Required modules:"
+        # Make list easier to grasp by limiting lines to 10 modules.
+        printf "    %s %s %s %s %s %s %s\n" $rootModules
+        echo
+        echo 'ERROR: The `kernel` argument to `makeModulesClosure` is missing the `/lib/modules` folder.'
+        echo '       Aborting since this would produce an empty output.'
+        echo '       If this is desired, pass `allowEmpty = true;` to `makeModulesClosure`.'
+        # Subshell used to lazily prefix all lines.
+        ) | sed -e 's/^/[makeModulesClosure] /'
         exit 1
     fi
 fi
