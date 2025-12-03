From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mlc: update `meta`
Date: Wed, 03 Dec 2025 06:37:47 +0000
Message-ID: <467387.patch.96569caeb86f@nixpkgs.nixlore.dev>
In-Reply-To: <467387@nixpkgs.nixlore.dev>
References: <467387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467387/commits/96569caeb86fc6343fb1059a1b8da6331a3a97a8
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add `meta.changelog`
- mark as supported only on x86_64-linux
- add `rrbutani` to maintainers
---
 pkgs/by-name/ml/mlc/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ml/mlc/package.nix b/pkgs/by-name/ml/mlc/package.nix
index 85e0b5940772..b1ccac210fae 100644
--- a/pkgs/by-name/ml/mlc/package.nix
+++ b/pkgs/by-name/ml/mlc/package.nix
@@ -31,10 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://software.intel.com/content/www/us/en/develop/articles/intelr-memory-latency-checker.html";
     description = "Intel Memory Latency Checker";
+    changelog = "${finalAttrs.meta.homepage}#ChangeLog";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ basvandijk ];
-    platforms = with lib.platforms; linux;
+    maintainers = with lib.maintainers; [
+      basvandijk
+      rrbutani
+    ];
+    platforms = [ "x86_64-linux" ];
     mainProgram = "mlc";
   };
 })
