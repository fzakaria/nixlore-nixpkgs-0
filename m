From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] nixos-vars: make age backend file extraction atomic
Date: Wed, 29 Jul 2026 18:52:10 +0000
Message-ID: <547171.patch.c31a1c56716c@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/c31a1c56716c0e3f78e7766ed0cc16b4115b4856
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ni/nixos-vars/example/config/backend-age.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
index fb3be25a5c20..7ce6f8e80ef6 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
@@ -177,11 +177,10 @@ in
         #!/bin/sh
         set -euo pipefail
         ${ageScript pkgs "deploy"} | ssh "${cfg.ssh.target}" -i "${cfg.ssh.identity}" '
-          # set -euo pipefail # <- Can't do this because it might not be bash :(
-          # Not atomic hhhhh. A better implementation would not do it like this!
-          rm -rf "${cfg.targetDirectory}"
-          mkdir -p "${cfg.targetDirectory}"
-          tar xf - -C "${cfg.targetDirectory}"
+          # set -euo pipefail # <- Can't do this; the shell might not be bash :(
+          mkdir -p "${cfg.targetDirectory}.tmp"
+          tar xf - -C "${cfg.targetDirectory}.tmp"
+          mv "${cfg.targetDirectory}.tmp" -T "${cfg.targetDirectory}"
         '
       ''
     );
