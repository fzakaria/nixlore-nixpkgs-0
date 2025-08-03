From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson: increase the maximum length of test logs
Date: Sun, 03 Aug 2025 21:40:46 +0000
Message-ID: <430767.patch.7b250a8bcb84@nixpkgs.nixlore.dev>
In-Reply-To: <430767@nixpkgs.nixlore.dev>
References: <430767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430767/commits/7b250a8bcb84006c736621e1a00b8ee35590b04d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meson really doesn’t want us to get useful information from test
failures! There’s no way to disable this limit entirely, so we just
set it to something ridiculous.
---
 pkgs/by-name/me/meson/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
index 7d9fd6de0e6d..a9feb15eedd3 100644
--- a/pkgs/by-name/me/meson/setup-hook.sh
+++ b/pkgs/by-name/me/meson/setup-hook.sh
@@ -72,7 +72,7 @@ mesonCheckPhase() {
     TERM=dumb ninja -j"$buildCores" $ninjaFlags "${ninjaFlagsArray[@]}" meson-test-prereq
 
     echoCmd 'mesonCheckPhase flags' "${flagsArray[@]}"
-    meson test --no-rebuild --print-errorlogs "${flagsArray[@]}"
+    meson test --no-rebuild --print-errorlogs --max-lines=1000000 "${flagsArray[@]}"
 
     runHook postCheck
 }
