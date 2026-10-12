From: "archandanime" <36922812+archandanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kasmweb: safely quote passwords during hash generation
Date: Mon, 12 Oct 2026 04:41:39 +0000
Message-ID: <573070.patch.c80eb10a86d7@nixpkgs.nixlore.dev>
In-Reply-To: <573070@nixpkgs.nixlore.dev>
References: <573070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573070/commits/c80eb10a86d744ac500d3471e266b6715b2c60f8
X-GitHub-Login: archandanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passwords containing percent signs (%) or whitespace were passed directly
as the format string to unquoted printf:

  printf @defaultAdminPassword@${ADMIN_SALT}

When a password contains format specifiers (e.g. %s) or whitespace,
printf attempts to interpret them, corrupting the input string before
hashing. This causes the generated hash to mismatch the user's actual
password, leading to permanent authentication failure.

Use `printf '%s' "..."` so passwords are treated strictly as literals.
---
 nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh b/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh
index 232fbf34028b..a2966f3305ac 100644
--- a/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh
+++ b/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh
@@ -92,9 +92,9 @@ sed -i -e "s/ token:.*/ token: \"@defaultManagerToken@\"/g" \
 
 # Generate a salt and hash for the desired passwords. Update the yaml
 ADMIN_SALT=$(cat /proc/sys/kernel/random/uuid)
-ADMIN_HASH=$(printf @defaultAdminPassword@${ADMIN_SALT} | sha256sum | cut -c-64)
+ADMIN_HASH=$(printf '%s' "@defaultAdminPassword@${ADMIN_SALT}" | sha256sum | cut -c-64)
 USER_SALT=$(cat /proc/sys/kernel/random/uuid)
-USER_HASH=$(printf @defaultUserPassword@${USER_SALT} | sha256sum | cut -c-64)
+USER_HASH=$(printf '%s' "@defaultUserPassword@${USER_SALT}" | sha256sum | cut -c-64)
 
 yq -i  '(.users.[] | select(.username=="admin@kasm.local") | .salt) = "'${ADMIN_SALT}'"'  @datastorePath@/conf/database/seed_data/default_properties.yaml
 yq -i  '(.users.[] | select(.username=="admin@kasm.local") | .pw_hash) = "'${ADMIN_HASH}'"'  @datastorePath@/conf/database/seed_data/default_properties.yaml
