From: "Danila Vershinin" <ciapnz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] writers.writeNginxConfig: fail only on HIGH-severity gixy findings
Date: Tue, 29 Sep 2026 05:57:14 +0000
Message-ID: <568119.patch.7bcfda1093b8@nixpkgs.nixlore.dev>
In-Reply-To: <568119@nixpkgs.nixlore.dev>
References: <568119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568119/commits/7bcfda1093b8aa568495cccca62aa67a95029138
X-GitHub-Login: dvershinin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gixy 0.2.x ships many advisory LOW/MEDIUM checks that flag typical
module-generated configs (e.g. default_server_flag fires on any two
virtual hosts sharing a listen socket without default_server). Those
are lint advice, not build errors: pass -lll so only HIGH-severity
findings fail the build, matching the effective behavior with gixy
0.1.21 which had none of these advisory checks.
---
 pkgs/build-support/writers/scripts.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 01afb249d407..e823733f90ec 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1106,7 +1106,10 @@ rec {
       ''
         printf "%s" "$text" | ${lib.getExe pkgs.nginx-config-formatter} --max-empty-lines 0 - > $out
         ${lib.getExe pkgs.gnused} -i 's/ ;/;/g' $out
-        gixy $out || (echo "\n\nThis can be caused by combining multiple incompatible services on the same hostname.\n\nFull merged config:\n\n"; cat $out; exit 1)
+        # Fail only on HIGH-severity findings: gixy >= 0.2 ships advisory
+        # LOW/MEDIUM checks (e.g. missing default_server) that flag most
+        # module-generated configs and are not build errors.
+        gixy -lll $out || (echo "\n\nThis can be caused by combining multiple incompatible services on the same hostname.\n\nFull merged config:\n\n"; cat $out; exit 1)
       '';
 
   /**
