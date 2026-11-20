From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dovecot_pigeonhole_0_5: mark as insecure
Date: Fri, 20 Nov 2026 23:15:15 +0000
Message-ID: <591062.patch.1f9b6718008e@nixpkgs.nixlore.dev>
In-Reply-To: <591062@nixpkgs.nixlore.dev>
References: <591062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591062/commits/1f9b6718008ec8930e1ab0987223e74ff89111ee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pigeonhole 0.5 is the Sieve plugin release line for Dovecot CE 2.3,
which is end of life upstream. No 0.5 release has been made since
0.5.21.1 (2024-08), and it can only be used with the insecure
dovecot_2_3 anyway.

(cherry picked from commit 48d6dacc062880af308661b3079d3ada613dd413)
---
 pkgs/by-name/do/dovecot_pigeonhole/0.5.nix     | 3 +++
 pkgs/by-name/do/dovecot_pigeonhole/generic.nix | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/pkgs/by-name/do/dovecot_pigeonhole/0.5.nix b/pkgs/by-name/do/dovecot_pigeonhole/0.5.nix
index 4de2e7419269..fa4f51eff910 100644
--- a/pkgs/by-name/do/dovecot_pigeonhole/0.5.nix
+++ b/pkgs/by-name/do/dovecot_pigeonhole/0.5.nix
@@ -7,4 +7,7 @@ import ./generic.nix {
     }:
     "https://pigeonhole.dovecot.org/releases/${dovecotMajorMinor}/dovecot-${dovecotMajorMinor}-pigeonhole-${version}.tar.gz";
   hash = "sha256-andOWZmgWYIPATEk0V+mHmReL+quG81azwPkBMoo9OE=";
+  knownVulnerabilities = [
+    "Pigeonhole 0.5 is the Sieve plugin for Dovecot CE 2.3, which is end of life upstream. It has had no release since 0.5.21.1 (2024-08). Consider switching to pkgs.dovecot_pigeonhole (2.4.x)."
+  ];
 }
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
index 9c844d4ffed8..0cc1b51c66a4 100644
--- a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
+++ b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
@@ -3,6 +3,7 @@
   url,
   hash,
   patches ? _: [ ],
+  knownVulnerabilities ? [ ],
 }:
 {
   lib,
@@ -93,5 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
       prince213
     ];
     platforms = lib.platforms.unix;
+    inherit knownVulnerabilities;
   };
 })
