From: =?utf-8?q?Kristoffer_S=C3=B8holm?= <k.soeholm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.buildMix: fix install hooks not running
Date: Thu, 11 Jun 2026 03:04:17 +0000
Message-ID: <530578.patch.a9e14abfd3b7@nixpkgs.nixlore.dev>
In-Reply-To: <530578@nixpkgs.nixlore.dev>
References: <530578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530578/commits/a9e14abfd3b718a449eea49645c720ceb78feb0b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8d4f99eecae190c7d4611d1341ad553829f78966)
---
 .../beam-modules/hooks/beam-module-install-hook.sh            | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/beam-modules/hooks/beam-module-install-hook.sh b/pkgs/development/beam-modules/hooks/beam-module-install-hook.sh
index ba66032751bc..273a8e622642 100644
--- a/pkgs/development/beam-modules/hooks/beam-module-install-hook.sh
+++ b/pkgs/development/beam-modules/hooks/beam-module-install-hook.sh
@@ -7,6 +7,8 @@
 beamModuleInstallHook() {
   echo "Executing beamModuleInstallHook"
 
+  runHook preInstall
+
   mkdir -p "$out/lib/erlang/lib/${beamModuleName}-${version}"
 
   # default to rebar3
@@ -25,6 +27,8 @@ beamModuleInstallHook() {
     fi
   done
 
+  runHook postInstall
+
   echo "Finished beamModuleInstallHook"
 }
 
