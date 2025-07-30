From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Wed, 30 Jul 2025 10:04:43 +0000
Message-ID: <426636.c3135646752@nixpkgs.nixlore.dev>
In-Reply-To: <426636@nixpkgs.nixlore.dev>
References: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636#issuecomment-3135646752
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This didn't work, because cp something to the same inode will update all the files connected to the inode as well. However, during further testing I discovered that this should work:

```
diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 5bd1f5078ad0..e37fe11820ec 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -132,20 +132,10 @@ patchShebangs() {
                 tmpFile=$(mktemp -t patchShebangs.XXXXXXXXXX)
                 sed -e "1 s|.*|#\!$escapedInterpreterLine|" "$f" > "$tmpFile"

-                # Make original file writable if it is read-only
-                local restoreReadOnly
-                if [[ ! -w "$f" ]]; then
-                    chmod +w "$f"
-                    restoreReadOnly=true
-                fi
-
-                # Replace the original file's content with the patched content
-                # (preserving permissions)
-                cat "$tmpFile" > "$f"
-                rm "$tmpFile"
-                if [[ -n "${restoreReadOnly:-}" ]]; then
-                    chmod -w "$f"
-                fi
+                # Preserve permissions
+                chmod --reference="$f" "$tmpFile"
+
+                cp --remove-destination "$tmpFile" "$f"

                 touch --date "$timestamp" "$f"
             fi
```

Rebuilding now again to test the full thing. If we want something like that I could add a test as well to the patch-shebangs, which should be quicker to iterate.
