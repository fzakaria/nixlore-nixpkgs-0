From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/72] nixos/pam: add assertion for autoOrderRules
Date: Sat, 18 Apr 2026 10:51:31 +0000
Message-ID: <511133.patch.a6144954c628@nixpkgs.nixlore.dev>
In-Reply-To: <511133@nixpkgs.nixlore.dev>
References: <511133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511133/commits/a6144954c6283ac14692579a6c746afe3fedf233
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 720f2229d084..ff996943efa1 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -901,7 +901,11 @@ let
         rules =
           let
             autoOrderRules = lib.flip lib.pipe [
-              (lib.imap1 (index: rule: rule // { order = lib.mkDefault (10000 + index * 100); }))
+              (lib.imap1 (
+                index: rule:
+                assert lib.assertMsg (!rule ? order) "the 'order' option may not be set when using autoOrderRules";
+                rule // { order = lib.mkDefault (10000 + index * 100); }
+              ))
               (map (rule: lib.nameValuePair rule.name (removeAttrs rule [ "name" ])))
               lib.listToAttrs
             ];
