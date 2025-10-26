From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: run nixDowloadDeps without configuration cache
Date: Sun, 26 Oct 2025 19:05:17 +0000
Message-ID: <455979.patch.eb2793c8c140@nixpkgs.nixlore.dev>
In-Reply-To: <455979@nixpkgs.nixlore.dev>
References: <455979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455979/commits/eb2793c8c140e3d22214353e4cf6769752adaaab
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the nixDownloadDeps task with configuration cache turned
on fails with

  Could not get unknown property 'configurations' for task ':nixDownloadDeps'

For that reason, we now explicitly disable configuration cache
when no other update task was specified.
---
 pkgs/development/tools/build-managers/gradle/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gradle/setup-hook.sh b/pkgs/development/tools/build-managers/gradle/setup-hook.sh
index 6c9c927f0c45..030eaedc9594 100644
--- a/pkgs/development/tools/build-managers/gradle/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/gradle/setup-hook.sh
@@ -54,7 +54,7 @@ gradleUpdateScript() {
     runHook preBuild
     runHook preGradleUpdate
 
-    gradle ${enableParallelUpdating:+--parallel} ${gradleUpdateTask:-nixDownloadDeps}
+    gradle ${enableParallelUpdating:+--parallel} ${gradleUpdateTask:-nixDownloadDeps --no-configuration-cache}
 
     runHook postGradleUpdate
 }
