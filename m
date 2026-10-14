From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/82] swiftPackages.swiftpmHook: support finding and using plugin servers
Date: Wed, 14 Oct 2026 12:57:18 +0000
Message-ID: <574002.patch.3dee1c3f0cdc@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/3dee1c3f0cdcf8f613fc742f9049adb9b1178b68
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift/by-name/sw/swiftpmHook/setup-hook.sh         | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
index a3d1b5b89e8c..82e58c11bd3a 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
@@ -13,7 +13,15 @@ swiftpm_addCVars() {
         fi
         # Compiler plugins
         if [[ "$d" =~ plugins(/testing)?$ && -n "$(ls "$d"/*@sharedLibrary@)" ]]; then
-            appendToVar swiftpmFlags -Xswiftc -plugin-path -Xswiftc "$d"
+            pluginServerPath="$1/libexec/swift/plugins"
+            if [[ -e "$1/libexec/swift/plugins" && "$(ls "$pluginServerPath" | wc -l)" -eq "1" ]]; then
+              # Only one plugin server in `libexec/swift/plugins` is supported for now.
+              # Support for more can be added later when it’s needed.
+              pluginServerExePath=$(realpath "$pluginServerPath"/*)
+              appendToVar swiftpmFlags -Xswiftc -external-plugin-path -Xswiftc "$d#$pluginServerExePath"
+            else
+              appendToVar swiftpmFlags -Xswiftc -plugin-path -Xswiftc "$d"
+            fi
         fi
     done < <(find "$1" -type d -and -regex "$swiftLibDir" -print0)
 }
