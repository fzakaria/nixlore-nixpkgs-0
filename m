From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] nixos-vars: enlarge the code snippet explaining how to write a generator backend
Date: Wed, 29 Jul 2026 18:52:15 +0000
Message-ID: <547171.patch.44abd4e0eb29@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/44abd4e0eb294dfe7a2e261de1862bd37b03a3c5
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-vars/README.md | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-vars/README.md b/pkgs/by-name/ni/nixos-vars/README.md
index 1c62dc14f9e7..010c1f62e53e 100644
--- a/pkgs/by-name/ni/nixos-vars/README.md
+++ b/pkgs/by-name/ni/nixos-vars/README.md
@@ -178,7 +178,15 @@ Generator backends are specified in a similar manner to prompt backends:
 
 ```nix
 {
+  # For a full example, see the example directory
   vars.generatorBackends.plain = {
+    get =
+      pkgs:
+      pkgs.writeScript "vars-plain-get" ''
+        #!/bin/sh
+        export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+        cat /var/lib/nixos-vars-plain/generators/"$1"/files/"$2" > "$out"
+      '';
     # ...
   };
 }
