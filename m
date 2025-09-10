From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] thinkfan: use --replace-fail
Date: Wed, 10 Sep 2025 11:08:40 +0000
Message-ID: <441742.patch.8101dc14557f@nixpkgs.nixlore.dev>
In-Reply-To: <441742@nixpkgs.nixlore.dev>
References: <441742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441742/commits/8101dc14557f5375ee8e3c56b92e9ca73ed1f1cc
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thinkfan/package.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/th/thinkfan/package.nix b/pkgs/by-name/th/thinkfan/package.nix
index bae3afa31acb..57347b91052d 100644
--- a/pkgs/by-name/th/thinkfan/package.nix
+++ b/pkgs/by-name/th/thinkfan/package.nix
@@ -7,7 +7,6 @@
   yaml-cpp,
   pkg-config,
   procps,
-  coreutils,
   smartSupport ? false,
   libatasmart,
 }:
@@ -23,17 +22,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-QqDWPOXy8E+TY5t0fFRAS8BGA7ZH90xecv5UsFfDssk=";
   };
 
-  postPatch = ''
-    # fix hardcoded install path
-    substituteInPlace CMakeLists.txt --replace /etc $out/etc
-
-    # fix command paths in unit files
-    for unit in rcscripts/systemd/*; do
-      substituteInPlace "$unit" \
-        --replace /bin/kill ${procps}/bin/kill \
-        --replace /usr/bin/pkill ${procps}/bin/pkill \
-        --replace /usr/bin/sleep ${coreutils}/bin/sleep
-    done
+  postPatch = # fix hardcoded install path
+  ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "/etc" "$out/etc"
+  ''
+  # fix command paths in unit files
+  + ''
+    substituteInPlace rcscripts/systemd/thinkfan-sleep.service \
+      --replace-fail "/usr/bin/pkill" "${lib.getExe' procps "pkill"}"
+    substituteInPlace rcscripts/systemd/thinkfan-wakeup.service \
+      --replace-fail "/usr/bin/pkill" "${lib.getExe' procps "pkill"}"
+    substituteInPlace rcscripts/systemd/thinkfan.service.cmake \
+      --replace-fail "/bin/kill" "${lib.getExe' procps "kill"}"
   '';
 
   cmakeFlags = [
