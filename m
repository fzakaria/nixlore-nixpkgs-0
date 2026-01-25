From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-oneapi: deprecate phases
Date: Sun, 25 Jan 2026 18:28:05 +0000
Message-ID: <483716.patch.e0c331bbef0f@nixpkgs.nixlore.dev>
In-Reply-To: <483716@nixpkgs.nixlore.dev>
References: <483716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483716/commits/e0c331bbef0f6f5bc78a5ec485f0ef832b617760
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/intel-oneapi/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/intel-oneapi/default.nix b/pkgs/development/libraries/intel-oneapi/default.nix
index 505543fca47f..7aa5ba13bb16 100644
--- a/pkgs/development/libraries/intel-oneapi/default.nix
+++ b/pkgs/development/libraries/intel-oneapi/default.nix
@@ -76,10 +76,7 @@
             depsByComponent.${shortName comp} or [ ]
         ) components;
 
-        phases = [
-          "installPhase"
-          "fixupPhase"
-        ];
+        dontUnpack = true;
 
         # See https://software.intel.com/content/www/us/en/develop/documentation/installation-guide-for-intel-oneapi-toolkits-linux/top/installation/install-with-command-line.html
         installPhase = ''
