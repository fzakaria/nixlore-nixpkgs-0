From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] command-not-found: init package
Date: Fri, 16 Oct 2026 21:40:03 +0000
Message-ID: <574536.rc4299611010@nixpkgs.nixlore.dev>
In-Reply-To: <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev> <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536#discussion_r4299611010
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/command-not-found/command-not-found.pl b/pkgs/by-name/co/command-not-found/command-not-found.pl
> @@ -6,10 +6,13 @@
>  use String::ShellQuote;
>  use Config;
> 
> +if ($#ARGV + 1 < 1) {
> +    print STDERR "command-not-found expects at least one argument.\n";
> +    exit 126;


```suggestion
    exit 127;
```

From https://pubs.opengroup.org/onlinepubs/9799919799/utilities/V3_chap02.html#tag_19_08_02:

> - If the command is not found, the exit status shall be 127.
> - Otherwise, if the command name is found, but it is not an executable utility, the exit status shall be 126.

If `command-not-found` is executed, I'd say we're already operating under the assumption that the command is not found. So as I understand it, we should exit with 127 here as well.
