From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/automx2: add `logLevel` option
Date: Tue, 04 Nov 2025 16:19:46 +0000
Message-ID: <458518.patch.9bf1fe347765@nixpkgs.nixlore.dev>
In-Reply-To: <458518@nixpkgs.nixlore.dev>
References: <458518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458518/commits/9bf1fe347765474ab01d9fdd149ba0e79dd1109b
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/automx2.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
index 39897e87f0d7..2ea00b6c12bd 100644
--- a/nixos/modules/services/mail/automx2.nix
+++ b/nixos/modules/services/mail/automx2.nix
@@ -138,6 +138,20 @@ in
           };
         };
       };
+
+      logLevel = lib.mkOption {
+        type = lib.types.enum [
+          "INFO"
+          "WARNING"
+          "DEBUG"
+          "ERROR"
+          "CRITICAL"
+        ];
+        default = "WARNING";
+        description = "Log level used for automx2 service.";
+        example = "DEBUG";
+      };
+
     };
   };
 
@@ -171,7 +185,7 @@ in
         Environment = [
           "AUTOMX2_CONF=${pkgs.writeText "automx2-conf" ''
             [automx2]
-            loglevel = WARNING
+            loglevel = ${cfg.logLevel}
             db_uri = sqlite:///:memory:
             proxy_count = 1
           ''}"
