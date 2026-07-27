From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] trunk-io: use pcre2grep for update version
Date: Mon, 27 Jul 2026 15:02:08 +0000
Message-ID: <546333.patch.321f3e0d5a9b@nixpkgs.nixlore.dev>
In-Reply-To: <546333@nixpkgs.nixlore.dev>
References: <546333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546333/commits/321f3e0d5a9be373f4753985227ac1486be2df33
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trunk-io/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trunk-io/update.sh b/pkgs/by-name/tr/trunk-io/update.sh
index 9110bb633527..c09028b4c36c 100755
--- a/pkgs/by-name/tr/trunk-io/update.sh
+++ b/pkgs/by-name/tr/trunk-io/update.sh
@@ -1,7 +1,7 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl pcre common-updater-scripts
+#!nix-shell -i bash -p curl pcre2 common-updater-scripts
 
 set -eu -o pipefail
 
-version="$(curl -fsSL https://trunk.io/releases/trunk | grep -Fi 'readonly TRUNK_LAUNCHER_VERSION=' | pcregrep -o1 '"(\d+(?:\.\d+)+)"')"
+version="$(curl -fsSL https://trunk.io/releases/trunk | grep -Fi 'readonly TRUNK_LAUNCHER_VERSION=' | pcre2grep -o1 '"(\d+(?:\.\d+)+)"')"
 update-source-version trunk-io "$version"
