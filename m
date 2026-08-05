From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 05 Aug 2026 14:01:28 +0000
Message-ID: <547171.rc3721201571@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3719200417@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3719200417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3721201571
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-vars/README.md b/pkgs/by-name/ni/nixos-vars/README.md
> @@ -0,0 +1,269 @@
> [...]
> +
> +The `list` argument must print (to standard out) a list of every file it currently finds on disk (or in the cloud, or wherever the secrets are stored). The format of the output goes as follows: every line contains a space separated list where the first element is the generator name, and the second element is the file name.
> +
> +These operations are not difficult to implement for in the easy case of managing a single machine. One thing to note is that backends might want to share secrets across multiple machines. The aforementioned `list` command must then only return secrets related to the given machine/configuration! (otherwise the CLI will ask the backend to delete every one of the files it finds in the list but not in the given machine/configuration).
> +
> +### Performing automatic updates
> +
> +Backends might need to perform maintenance work on the secret files on disk. Think re-keying when using `age` keys and a new recipient is added, or perhaps rotating API keys when storing the secrets remotely. A backend can provide a `fixup` script, which will be run after each `generate` command (and will be given, as you might've guessed, a generator name and a file name as arguments).

It runs for all variables, as of right now. I think passing it a `list`-style output would probably be good. 

> but we probably need to know the backend specific actions as well, hmm.

What do you mean?

> but we probably need to know the backend specific actions as well, hmm.

This would work, although it would add a bit more effort to creating a new backend, so I wouldn't do it unless some use-case required it.
