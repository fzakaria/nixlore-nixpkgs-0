From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] patchShebangs: chmod only user permissions
Date: Sun, 16 Nov 2025 18:35:28 +0000
Message-ID: <462319.patch.0274f94d749b@nixpkgs.nixlore.dev>
In-Reply-To: <462319@nixpkgs.nixlore.dev>
References: <462319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462319/commits/0274f94d749b8287329a0bd2babd35ff2482dd86
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #462298. chmod -w can report exit status 1 if it removes user
write but not group write permissions (as it does if the umask contains
group write). Specifically targeting user write avoids this issue and is
what we want anyway.
---
 pkgs/build-support/setup-hooks/patch-shebangs.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 5bd1f5078ad0..5c583753f905 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -135,7 +135,7 @@ patchShebangs() {
                 # Make original file writable if it is read-only
                 local restoreReadOnly
                 if [[ ! -w "$f" ]]; then
-                    chmod +w "$f"
+                    chmod u+w "$f"
                     restoreReadOnly=true
                 fi
 
@@ -144,7 +144,7 @@ patchShebangs() {
                 cat "$tmpFile" > "$f"
                 rm "$tmpFile"
                 if [[ -n "${restoreReadOnly:-}" ]]; then
-                    chmod -w "$f"
+                    chmod u-w "$f"
                 fi
 
                 touch --date "$timestamp" "$f"
