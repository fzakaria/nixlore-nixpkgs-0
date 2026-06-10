From: =?utf-8?q?Kristoffer_S=C3=B8holm?= <k.soeholm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.buildMix: fix install hooks not running
Date: Wed, 10 Jun 2026 20:44:18 +0000
Message-ID: <530508.patch.8d4f99eecae1@nixpkgs.nixlore.dev>
In-Reply-To: <530508@nixpkgs.nixlore.dev>
References: <530508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530508/commits/8d4f99eecae190c7d4611d1341ad553829f78966
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
