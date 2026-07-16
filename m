From: "kaichaosun" <kaichaosuna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt wrap hook: preset LANG=C to dodge bash 5.3 macOS segfault (nixpkgs#431934)
Date: Thu, 16 Jul 2026 06:26:44 +0000
Message-ID: <542479.patch.9efc6973c73d@nixpkgs.nixlore.dev>
In-Reply-To: <542479@nixpkgs.nixlore.dev>
References: <542479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542479/commits/9efc6973c73d9e262185393043054d8e4dd81359
X-GitHub-Login: kaichaosun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
index 248d00b3dda2..5609ef53365b 100644
--- a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
@@ -85,6 +85,11 @@ if [[ -z "${__nix_wrapQtAppsHook-}" ]]; then
         done
         qtWrapperDoneForOuputs+=("$prefix")
 
+        # bash 5.3 segfaults on some macOS when the isELF/isMachO fixup helpers do a
+        # transient `LANG=C read` in a forked subshell with no locale set. Presetting
+        # LANG makes that switch a no-op.
+        export LANG="${LANG:-C}"
+
         local targetDirs=("$prefix/bin" "$prefix/sbin" "$prefix/libexec" "$prefix/Applications" "$prefix/"*.app)
         echo "wrapping Qt applications in ${targetDirs[*]}"
 
