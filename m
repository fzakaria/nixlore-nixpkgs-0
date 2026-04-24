From: "Eduardo Maia" <emaiax@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iterm2: fix download URL extraction in update script
Date: Fri, 24 Apr 2026 21:16:37 +0000
Message-ID: <513184.patch.ff26205d89f9@nixpkgs.nixlore.dev>
In-Reply-To: <513184@nixpkgs.nixlore.dev>
References: <513184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513184/commits/ff26205d89f90feea321dfb94395c8b6d6cfb1fe
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/iterm2/update.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/it/iterm2/update.sh b/pkgs/by-name/it/iterm2/update.sh
index 8a36786c47f4..8533f87ee047 100755
--- a/pkgs/by-name/it/iterm2/update.sh
+++ b/pkgs/by-name/it/iterm2/update.sh
@@ -4,12 +4,12 @@ set -eu -o pipefail
 
 currentVersion=$(nix-instantiate --eval -E "with import ./. {}; iterm2.version or (lib.getVersion iterm2)" | tr -d '"')
 
-downloadUrl=$(
+downloadUrls=$(
   curl -sL "https://iterm2.com/downloads.html" |
   grep -o -E 'href="[^"]*iTerm2[^"]*\.zip"' |
-  sed 's/href="//;s/"//' |
-  head -1
+  sed 's/href="//;s/"//'
 )
+downloadUrl=$(echo "$downloadUrls" | head -1)
 
 if [[ -z "$downloadUrl" ]]; then
   echo >&2 "Failed to extract download url from iTerm2 downloads page"
