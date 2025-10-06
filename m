From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib-tests is flaky (?)
Date: Mon, 06 Oct 2025 02:02:47 +0000
Message-ID: <448756.c3369685502@nixpkgs.nixlore.dev>
In-Reply-To: <448756@nixpkgs.nixlore.dev>
References: <448756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448756#issuecomment-3369685502
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe running out of inotify watches? `sysctl fs.inotify.max_user_watches` on the runner? Not that I know how to fix it...

This should actually show the error message

```diff
diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
index 78170ebc8391..ca66ee66c656 100755
--- a/lib/fileset/tests.sh
+++ b/lib/fileset/tests.sh
@@ -199,7 +199,7 @@ withFileMonitor() {
 
             # Synchronously wait until inotifywait is ready
             while read -r -u "${watcher[0]}" line && [[ "$line" != "Watches established." ]]; do
-                :
+                [[ $line != "Setting up watches." ]] && echo "$line" >&2
             done
 
             # Call the function that should not read the given paths and delete them afterwards
```
