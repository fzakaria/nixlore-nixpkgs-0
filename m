From: "Oleksandr Usov" <a.s.usov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/config/users-groups.nix: Fix shellcheck errors when systemd.enableStrictShellChecks is enabled.
Date: Sun, 19 Oct 2025 03:03:04 +0000
Message-ID: <453407.patch.effee7514570@nixpkgs.nixlore.dev>
In-Reply-To: <453407@nixpkgs.nixlore.dev>
References: <453407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453407/commits/effee75145703f0a066dffe7dc514c0658d698c3
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 14 ++++++++++----
 nixos/tests/systemd-user-linger.nix   |  1 +
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index e2f9e7b5a8f0..c00ff29eb889 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -908,13 +908,19 @@ in
           ''
             mkdir -vp ${lingerDir}
             cd ${lingerDir}
-            for user in $(ls); do
-              if ! id "$user" >/dev/null; then
-                echo "Removing linger for missing user $user"
-                rm --force -- "$user"
+            for user in *; do
+              # empty glob will run once
+              if [ -e "$user" ]; then
+                if ! id "$user" >/dev/null; then
+                  echo "Removing linger for missing user $user"
+                  rm --force -- "$user"
+                fi
               fi
             done
+            # using find here is overkill, suppress shellcheck warning re iterating over ls output
+            # shellcheck disable=2012
             ls | sort | comm -3 -1 ${lingeringUsersFile} - | xargs -r ${pkgs.systemd}/bin/loginctl disable-linger
+            # shellcheck disable=2012
             ls | sort | comm -3 -2 ${lingeringUsersFile} - | xargs -r ${pkgs.systemd}/bin/loginctl  enable-linger
           '';
 
diff --git a/nixos/tests/systemd-user-linger.nix b/nixos/tests/systemd-user-linger.nix
index 32094c74fa56..d09f5d6756a1 100644
--- a/nixos/tests/systemd-user-linger.nix
+++ b/nixos/tests/systemd-user-linger.nix
@@ -18,6 +18,7 @@
           uid = 10001;
         };
       };
+      systemd.enableStrictShellChecks = true;
     };
 
   testScript =
