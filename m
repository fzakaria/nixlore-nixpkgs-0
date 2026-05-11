From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/pam: wrap `unix_chkpwd` with `nssModules.path` if set
Date: Mon, 11 May 2026 20:48:11 +0000
Message-ID: <519148.patch.2c869daef1e3@nixpkgs.nixlore.dev>
In-Reply-To: <519148@nixpkgs.nixlore.dev>
References: <519148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519148/commits/2c869daef1e3eb00684ac72caf2eab50ad12dfe8
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 5130987bed1c..acb402110c4c 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -2554,7 +2554,18 @@ in
         setuid = true;
         owner = "root";
         group = "root";
-        source = "${package}/bin/unix_chkpwd";
+        source =
+          if (config.system.nssModules.path != [ ]) then
+            pkgs.runCommand "unix_chkpwd-with-nssModules"
+              {
+                nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
+              }
+              ''
+                makeWrapper ${package}/bin/unix_chkpwd $out \
+                  --prefix LD_LIBRARY_PATH : ${config.system.nssModules.path}
+              ''
+          else
+            "${package}/bin/unix_chkpwd";
       };
     };
 
