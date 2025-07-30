From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Wed, 30 Jul 2025 06:23:49 +0000
Message-ID: <426636.c3135003546@nixpkgs.nixlore.dev>
In-Reply-To: <426636@nixpkgs.nixlore.dev>
References: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636#issuecomment-3135003546
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also working on a global fix to the patch-shebangs, but not sure if it is desired:
```
diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 5bd1f5078ad0..fb2a24776390 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -131,21 +131,9 @@ patchShebangs() {
                 # (sed -i on $out/x creates tmpfile /nix/store/x which fails on macos + sandbox)
                 tmpFile=$(mktemp -t patchShebangs.XXXXXXXXXX)
                 sed -e "1 s|.*|#\!$escapedInterpreterLine|" "$f" > "$tmpFile"
-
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
+                cp "$tmpFile" "$f"

                 touch --date "$timestamp" "$f"
             fi
```

I'm rebuilding the world right now to test it. I'm pretty sure it will work, my main concern is with the macOS systems, if they are using the BSD chmod which doesn't support `--reference`. Otherwise we should be able to use stat (`stat --printf "%a" "%f"`), which is GNU stat, since we already use it for the timestamp with `--printf`.
