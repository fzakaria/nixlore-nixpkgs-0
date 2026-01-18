From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argononed: unstable-2022-03-25 -> 0.4.1-unstable-2025-12-26
Date: Sun, 18 Jan 2026 13:36:49 +0000
Message-ID: <481187.rc2702419536@nixpkgs.nixlore.dev>
In-Reply-To: <481187.patch.bc7428c30a04@nixpkgs.nixlore.dev>
References: <481187@nixpkgs.nixlore.dev> <481187.patch.bc7428c30a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481187#discussion_r2702419536
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argononed/fix-hardcoded-reboot-poweroff-paths.patch b/pkgs/by-name/ar/argononed/fix-hardcoded-reboot-poweroff-paths.patch
> @@ -1,18 +1,18 @@
> [...]
> - #else
> -     log_message(LOG_INFO,"Daemon Ready");
> +@@ -665,13 +665,13 @@
> +         {
> +             log_message(LOG_DEBUG, "EXEC REBOOT");
> +             sync();
> +-            system("/sbin/reboot");
> ++            system("/run/current-system/sw/bin/reboot");

These absolute paths will break on non-NixOS systems, `system` looks up PATH so this should be enough.
```suggestion
+            system("reboot");
```
