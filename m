From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ipa: add timeserver enable option
Date: Fri, 14 Nov 2025 22:36:22 +0000
Message-ID: <461739.patch.5ffe57b89f45@nixpkgs.nixlore.dev>
In-Reply-To: <461739@nixpkgs.nixlore.dev>
References: <461739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461739/commits/5ffe57b89f45e5f5f015ee4eb627c4da188c0e2f
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/ipa.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
index a1e7bd72b986..695de6e2d230 100644
--- a/nixos/modules/security/ipa.nix
+++ b/nixos/modules/security/ipa.nix
@@ -84,6 +84,12 @@ in
         description = "Whether to cache credentials.";
       };
 
+      useAsTimeserver = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Whether to add the IPA server to the timeserver.";
+      };
+
       ipaHostname = lib.mkOption {
         type = lib.types.str;
         example = "myworkstation.example.com";
@@ -287,7 +293,7 @@ in
       };
     };
 
-    networking.timeServers = lib.singleton cfg.server;
+    networking.timeServers = lib.optional cfg.useAsTimeserver cfg.server;
 
     security.pki.certificateFiles = lib.singleton cfg.certificate;
   };
