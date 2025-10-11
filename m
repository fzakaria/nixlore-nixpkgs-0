From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/90] nixos/tpm2: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:32 +0000
Message-ID: <450933.patch.c047d0d3fe46@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/c047d0d3fe46c14efb8402c82bd64ab98998d433
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/tpm2.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index 1fefc8f38adc..34556f96ec21 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -162,7 +162,7 @@ in
         description = ''
           Directory that contains all cryptographic profiles known to FAPI.
         '';
-        type = lib.types.str;
+        type = lib.types.path;
         default = "${pkgs.tpm2-tss}/etc/tpm2-tss/fapi-profiles/";
         defaultText = lib.literalExpression "\${pkgs.tpm2-tss}/etc/fapi-profiles/";
       };
@@ -179,7 +179,7 @@ in
         description = ''
           The directory where system objects, policies, and imported objects are stored.
         '';
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/lib/tpm2-tss/keystore";
       };
 
@@ -211,7 +211,7 @@ in
         description = ''
           The directory for the event log.
         '';
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/log/tpm2-tss/eventlog/";
       };
 
@@ -250,7 +250,7 @@ in
         description = ''
           The binary bios measurements.
         '';
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/sys/kernel/security/tpm0/binary_bios_measurements";
       };
 
@@ -258,7 +258,7 @@ in
         description = ''
           The binary IMA measurements (Integrity Measurement Architecture).
         '';
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/sys/kernel/security/ima/binary_runtime_measurements";
       };
     };
