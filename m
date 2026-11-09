From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pkgConfigCheckHook: check module Requires with --exists
Date: Mon, 09 Nov 2026 04:33:57 +0000
Message-ID: <585259.patch.409614c34f5f@nixpkgs.nixlore.dev>
In-Reply-To: <585259@nixpkgs.nixlore.dev>
References: <585259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585259/commits/409614c34f5f693bb861c078ef5dd42143b64f4d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--modversion does not check module dependencies. --exist does.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pk/pkgConfigCheckHook/pkgConfigCheckHook.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/pkgConfigCheckHook.sh b/pkgs/by-name/pk/pkgConfigCheckHook/pkgConfigCheckHook.sh
index 195250059c02..87aa013e0c9c 100644
--- a/pkgs/by-name/pk/pkgConfigCheckHook/pkgConfigCheckHook.sh
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/pkgConfigCheckHook.sh
@@ -15,10 +15,12 @@ pkgConfigCheckHook() {
   # Module names do not contain spaces
   # shellcheck disable=SC2206,2048
   for moduleName in ${pkgConfigModules[*]-}; do
-    if ! moduleVersion="$(@pkgconfig@ --modversion "$moduleName")"; then
+    # unlike --modversion, --exists also resolves the module's Requires
+    if ! @pkgconfig@ --exists --print-errors "$moduleName"; then
       nixErrorLog "pkg-config module $moduleName not found"
       exit 1
     fi
+    moduleVersion="$(@pkgconfig@ --modversion "$moduleName")"
     nixInfoLog "pkg-config module $moduleName has version $moduleVersion"
 
     if [[ -z "${dontPkgConfigCheckVersion-}" && "$moduleVersion" != "$version" ]]; then
