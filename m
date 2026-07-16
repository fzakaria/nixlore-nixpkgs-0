From: "kaichaosun" <kaichaosuna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt wrap hook: preset LANG=C to dodge bash 5.3 macOS segfault (nixpkgs#431934)
Date: Thu, 16 Jul 2026 06:16:36 +0000
Message-ID: <542476.patch.4c9f78d4b96e@nixpkgs.nixlore.dev>
In-Reply-To: <542476@nixpkgs.nixlore.dev>
References: <542476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542476/commits/4c9f78d4b96e8526197459eb0c5a618f2ee96f64
X-GitHub-Login: kaichaosun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
index cc3e9179475d..bae57bbb1b4b 100644
--- a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
@@ -74,6 +74,11 @@ if [[ -z "${__nix_wrapQtAppsHook-}" ]]; then
         [ -z "$wrapQtAppsHookHasRun" ] || return 0
         wrapQtAppsHookHasRun=1
 
+        # bash 5.3 segfaults on some macOS when the isELF/isMachO fixup helpers do a
+        # transient `LANG=C read` in a forked subshell with no locale set. Presetting
+        # LANG makes that switch a no-op.
+        export LANG="${LANG:-C}"
+
         local targetDirs=("$prefix/bin" "$prefix/sbin" "$prefix/libexec" "$prefix/Applications" "$prefix/"*.app)
         echo "wrapping Qt applications in ${targetDirs[@]}"
 
