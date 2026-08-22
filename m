From: "Ravi Arnan" <raviarnankeren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird: export the whole preStart environment
Date: Sat, 22 Aug 2026 05:29:42 +0000
Message-ID: <555298.patch.14681d61faf0@nixpkgs.nixlore.dev>
In-Reply-To: <555298@nixpkgs.nixlore.dev>
References: <555298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555298/commits/14681d61faf01c5040139e4146145fd861c1a492
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`export ${toShellVars client.environment}` exports only the first
variable. toShellVars emits one assignment per line, so `export` applies
to that line alone and the remaining seven are bare assignments.

With `systemd.enableStrictShellChecks = true` shellcheck then reports
SC2034 for every variable except the alphabetically first one, which is
also the only one the script reads, and the unit script, and with it the
whole system closure, fails to build.

Keep toShellVars and its quoting and export the names afterwards.
`set -o allexport` around the block does not work here: shellcheck does
not model it and still reports SC2034.

Fixes #543380

Assisted-by: Claude Code (claude-opus-5)
---
 nixos/modules/services/networking/netbird.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index baba9801ecd5..51114b01adb8 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -6,6 +6,7 @@
 }:
 let
   inherit (lib)
+    attrNames
     attrValues
     concatLists
     concatStringsSep
@@ -807,7 +808,8 @@ in
                 ]
               )
             }:$PATH"
-            export ${toShellVars client.environment}
+            ${toShellVars client.environment}
+            export ${concatStringsSep " " (attrNames client.environment)}
 
             # merge /etc/${client.dir.baseName}/config.d' into "$NB_CONFIG"
             {
