From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teamspeak6-client: fix update script
Date: Wed, 14 Oct 2026 01:04:47 +0000
Message-ID: <573839.patch.d1275a11089d@nixpkgs.nixlore.dev>
In-Reply-To: <573839@nixpkgs.nixlore.dev>
References: <573839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573839/commits/d1275a11089d6bc3e4ab4cfd62d75dc0ab28776d
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teamspeak6-client/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/teamspeak6-client/update.sh b/pkgs/by-name/te/teamspeak6-client/update.sh
index c163dfa09648..28cc59325917 100755
--- a/pkgs/by-name/te/teamspeak6-client/update.sh
+++ b/pkgs/by-name/te/teamspeak6-client/update.sh
@@ -4,9 +4,9 @@ set -euo pipefail
 
 latest_version=$(
     curl https://teamspeak.com/en/downloads/#ts6client | \
-    rg -o 'https://files.teamspeak-services.com/pre_releases/client/.*/teamspeak-client.tar.gz' | \
+    rg -o 'https://files.teamspeak-services.com/pre_releases/client/.*/teamspeak-client.tar.xz' | \
     head -n1 | \
-    sed -n 's|.*/client/\(.*\)/teamspeak-client.tar.gz|\1|p'
+    sed -n 's|.*/client/\(.*\)/teamspeak-client.tar.xz|\1|p'
 )
 current_version=$(nix eval --raw .#teamspeak6-client.version)
 
