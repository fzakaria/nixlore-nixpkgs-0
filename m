From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {,nixos/}postfix: remove setgid from sendmail wrapper, remove mailq wrapper
Date: Sun, 15 Nov 2026 22:33:44 +0000
Message-ID: <570671.rc4580540012@nixpkgs.nixlore.dev>
In-Reply-To: <570671.rc4567954095@nixpkgs.nixlore.dev>
References: <570671@nixpkgs.nixlore.dev> <570671.rc4567954095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570671#discussion_r4580540012
X-GitHub-Login: rntpts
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

I moved the `msg_fatal` into both branches instead so it can show the proper syscall in the message. Might be helpful should it ever come to debugging this.
