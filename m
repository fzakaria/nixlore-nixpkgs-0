From: "langsjo" <104687438+langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breakpointHook: enter the build as nixbld instead of root
Date: Sat, 20 Dec 2025 19:50:11 +0000
Message-ID: <472796.patch.e8446c8acbfd@nixpkgs.nixlore.dev>
In-Reply-To: <472796@nixpkgs.nixlore.dev>
References: <472796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472796/commits/e8446c8acbfde8ca7318a3040285b0f62c0c4ce2
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/breakpointHook/attach.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/breakpointHook/attach.sh b/pkgs/by-name/br/breakpointHook/attach.sh
index afc192342fbc..f72e822651fd 100755
--- a/pkgs/by-name/br/breakpointHook/attach.sh
+++ b/pkgs/by-name/br/breakpointHook/attach.sh
@@ -73,7 +73,7 @@ pwd="$(readlink /proc/$pid/cwd)"
 # bash needs to be executed with --init-file /build/env-vars to include the bash native
 #   variables like ones declared via `declare -a`.
 # If another shell is chosen via `debugShell`, it will only have simple env vars avaialable.
-exec nsenter --mount --ipc --uts --pid  --net --target "$pid" "$bashInteractive" -c "
+exec nsenter --mount --ipc --uts --pid --user --setuid follow --setgid follow --net --target "$pid" "$bashInteractive" -c "
   set -eu -o pipefail
   source \"$buildDir/env-vars\"
   cd \"$pwd\"
