From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] nixos/ghostunnel: replace systemd `script` with `ExecStart`
Date: Mon, 19 Jan 2026 14:25:11 +0000
Message-ID: <481640.patch.948247a4205b@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/948247a4205b4daa0308eef99a0342d3b6c5c7d6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/ghostunnel.nix        | 51 ++++++++++---------
 1 file changed, 26 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/networking/ghostunnel.nix b/nixos/modules/services/networking/ghostunnel.nix
index 815118ac3d38..0ccfc58116fd 100644
--- a/nixos/modules/services/networking/ghostunnel.nix
+++ b/nixos/modules/services/networking/ghostunnel.nix
@@ -190,32 +190,33 @@ let
               ++ optional (config.cert != null) "cert:${config.cert}"
               ++ optional (config.key != null) "key:${config.key}"
               ++ optional (config.cacert != null) "cacert:${config.cacert}";
+
+            ExecStart = concatStringsSep " " (
+              [
+                "${mainCfg.package}/bin/ghostunnel"
+                # ghostunnel's landlock rules don't like reading the CA certs from /etc
+                # because they are links to /nix/store, which isn't part of its rules
+                "--disable-landlock"
+              ]
+              ++ optional (config.keystore != null) "--keystore=\"\${CREDENTIALS_DIRECTORY}\"/keystore"
+              ++ optional (config.cert != null) "--cert=\"\${CREDENTIALS_DIRECTORY}\"/cert"
+              ++ optional (config.key != null) "--key=\"\${CREDENTIALS_DIRECTORY}\"/key"
+              ++ optional (config.cacert != null) "--cacert=\"\${CREDENTIALS_DIRECTORY}\"/cacert"
+              ++ [
+                "server"
+                "--listen ${config.listen}"
+                "--target ${config.target}"
+              ]
+              ++ optional config.allowAll "--allow-all"
+              ++ map (v: "--allow-cn=${escapeShellArg v}") config.allowCN
+              ++ map (v: "--allow-ou=${escapeShellArg v}") config.allowOU
+              ++ map (v: "--allow-dns=${escapeShellArg v}") config.allowDNS
+              ++ map (v: "--allow-uri=${escapeShellArg v}") config.allowURI
+              ++ optional config.disableAuthentication "--disable-authentication"
+              ++ optional config.unsafeTarget "--unsafe-target"
+              ++ [ config.extraArguments ]
+            );
           };
-          script = concatStringsSep " " (
-            [
-              "${mainCfg.package}/bin/ghostunnel"
-              # ghostunnel's landlock rules don't like reading the CA certs from /etc
-              # because they are links to /nix/store, which isn't part of its rules
-              "--disable-landlock"
-            ]
-            ++ optional (config.keystore != null) "--keystore=$CREDENTIALS_DIRECTORY/keystore"
-            ++ optional (config.cert != null) "--cert=$CREDENTIALS_DIRECTORY/cert"
-            ++ optional (config.key != null) "--key=$CREDENTIALS_DIRECTORY/key"
-            ++ optional (config.cacert != null) "--cacert=$CREDENTIALS_DIRECTORY/cacert"
-            ++ [
-              "server"
-              "--listen ${config.listen}"
-              "--target ${config.target}"
-            ]
-            ++ optional config.allowAll "--allow-all"
-            ++ map (v: "--allow-cn=${escapeShellArg v}") config.allowCN
-            ++ map (v: "--allow-ou=${escapeShellArg v}") config.allowOU
-            ++ map (v: "--allow-dns=${escapeShellArg v}") config.allowDNS
-            ++ map (v: "--allow-uri=${escapeShellArg v}") config.allowURI
-            ++ optional config.disableAuthentication "--disable-authentication"
-            ++ optional config.unsafeTarget "--unsafe-target"
-            ++ [ config.extraArguments ]
-          );
         };
       };
     };
