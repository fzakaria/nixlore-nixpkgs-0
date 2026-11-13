From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {,nixos/}postfix: remove setgid from sendmail wrapper, remove mailq wrapper
Date: Fri, 13 Nov 2026 19:55:45 +0000
Message-ID: <570671.rc4567954095@nixpkgs.nixlore.dev>
In-Reply-To: <570671.patch.5dcfbad80aff@nixpkgs.nixlore.dev>
References: <570671@nixpkgs.nixlore.dev> <570671.patch.5dcfbad80aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570671#discussion_r4567954095
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postfix/sendmail-postdrop-postqueue-wrapper.patch b/pkgs/by-name/po/postfix/sendmail-postdrop-postqueue-wrapper.patch
> @@ -0,0 +1,103 @@
> [...]
> +@@ -144,7 +144,11 @@ NORETURN mail_run_replace(const char *dir, char **argv)
> + {
> +     char   *path;
> + 
> +-    path = concatenate(dir, "/", argv[0], (char *) 0);
> +-    execv(path, argv);
> ++    if (dir == NULL) {
> ++      execvp(argv[0], argv);

The `dir == NULL` branch in `mail_run_replace()` leaves `path` uninitialized. If `execvp()` fails, the subsequent `msg_fatal("execv %s: %m", path)` passes that uninitialized pointer to `%s`, potentially crashing instead of reporting the execution failure.

Could you set `path = argv[0]` in that branch? That would preserve a meaningful diagnostic for both execution paths.
