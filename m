From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] security-ca: make ca bundle overrideable via internal option
Date: Fri, 20 Mar 2026 11:43:35 +0000
Message-ID: <501605.patch.4387f120ef47@nixpkgs.nixlore.dev>
In-Reply-To: <501605@nixpkgs.nixlore.dev>
References: <501605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501605/commits/4387f120ef479f8e13561ae104a303e04f40c7c5
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/ca.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
index f634b9766961..2284d99e3252 100644
--- a/nixos/modules/security/ca.nix
+++ b/nixos/modules/security/ca.nix
@@ -94,6 +94,11 @@ in
         (Read-only) the path to the final bundle of certificate authorities as a single file.
       '';
     };
+
+    security.pki.caBundlePackage = lib.mkOption {
+      type = lib.types.path;
+      internal = true;
+    };
   };
 
   config = lib.mkMerge [
@@ -111,7 +116,10 @@ in
       # P11-Kit trust source.
       environment.etc."ssl/trust-source".source = "${cacertPackage.p11kit}/etc/ssl/trust-source";
     })
-    { security.pki.caBundle = caBundle; }
+    {
+      security.pki.caBundlePackage = caBundle;
+      security.pki.caBundle = cfg.caBundlePackage;
+    }
   ];
 
 }
