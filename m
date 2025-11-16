From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] patchShebangs: Reset restoreReadOnly to empty every loop
Date: Sun, 16 Nov 2025 18:35:30 +0000
Message-ID: <462319.patch.560f431c7369@nixpkgs.nixlore.dev>
In-Reply-To: <462319@nixpkgs.nixlore.dev>
References: <462319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462319/commits/560f431c736984090b472877979ce3d778942b3c
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`local` means function-local, not loop-local, so
`restoreReadOnly` was staying true forever after being set true the
first time.
---
 pkgs/build-support/setup-hooks/patch-shebangs.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 5c583753f905..6ee5987f905d 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -133,7 +133,7 @@ patchShebangs() {
                 sed -e "1 s|.*|#\!$escapedInterpreterLine|" "$f" > "$tmpFile"
 
                 # Make original file writable if it is read-only
-                local restoreReadOnly
+                local restoreReadOnly=
                 if [[ ! -w "$f" ]]; then
                     chmod u+w "$f"
                     restoreReadOnly=true
